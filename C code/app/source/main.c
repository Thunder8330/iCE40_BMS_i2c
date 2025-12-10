// #################################################################################################
// #  < NEO430 Bootloader >                                                                        #
// # ********************************************************************************************* #
// # Boot from IMEM, UART or SPI Flash at SPI.CS[0]                                                #
// #                                                                                               #
// # UART configuration: 8N1 at 19200 baud                                                         #
// # Boot Flash: 8-bit SPI, 24-bit addresses (like Micron N25Q032A) @ NEO430_SPI.CS[0]             #
// # NEO430_GPIO.out[0] is used as high-active status LED                                          #
// #                                                                                               #
// # Auto boot sequence after timeout:                                                             #
// #  -> Try booting from SPI flash at SPI.CS[0]                                                   #
// #  -> Permanently light up status led and freeze if SPI flash booting attempt fails             #
// # ********************************************************************************************* #
// # BSD 3-Clause License                                                                          #
// #                                                                                               #
// # Copyright (c) 2020, Stephan Nolting. All rights reserved.                                     #
// #                                                                                               #
// # Redistribution and use in source and binary forms, with or without modification, are          #
// # permitted provided that the following conditions are met:                                     #
// #                                                                                               #
// # 1. Redistributions of source code must retain the above copyright notice, this list of        #
// #    conditions and the following disclaimer.                                                   #
// #                                                                                               #
// # 2. Redistributions in binary form must reproduce the above copyright notice, this list of     #
// #    conditions and the following disclaimer in the documentation and/or other materials        #
// #    provided with the distribution.                                                            #
// #                                                                                               #
// # 3. Neither the name of the copyright holder nor the names of its contributors may be used to  #
// #    endorse or promote products derived from this software without specific prior written      #
// #    permission.                                                                                #
// #                                                                                               #
// # THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND ANY EXPRESS   #
// # OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF               #
// # MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE    #
// # COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL,     #
// # EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE #
// # GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED    #
// # AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING     #
// # NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED  #
// # OF THE POSSIBILITY OF SUCH DAMAGE.                                                            #
// # ********************************************************************************************* #
// # The NEO430 Processor - https://github.com/stnolting/neo430                                    #
// #################################################################################################

// Libraries
#include <neo430.h>
#include <stdint.h>
#include <bms.h>

// SPI flash: NEO430 boot base address
#define SPI_FLASH_SERIAL_ADR  	0x00040000L

// Configuration
#define BAUD_RATE        19200 // default UART baud rate
#define GNSS_BAUD_RATE   9600  // GNSS Baud rate
#define CSAC_BAUD_RATE   39200 // GNSS Baud rate
#define AUTOBOOT_TIMEOUT 4     // countdown (seconds) to auto boot
#define STATUS_LED       0     // GPIO.out(0) is status LED

// SPI flash hardware configuration
#define SPI_FLASH_CS     0

// SPI flash commands
#define SPI_FLASH_CMD_READ           0x03
#define SPI_FLASH_CMD_READ_STATUS    0x05
#define SPI_FLASH_CMD_WRITE_ENABLE   0x06
#define SPI_FLASH_CMD_PAGE_PROGRAM   0x02
#define SPI_FLASH_CMD_SECTOR_ERASE   0xD8
#define SPI_FLASH_CMD_READ_ID        0x9E
#define SPI_FLASH_CMD_POWER_DOWN     0xB9
#define SPI_FLASH_CMD_RELEASE        0xAB

// Image sources
#define UART_IMAGE       0x00
#define EEPROM_IMAGE_SPI 0x01

// Error codes
#define ERROR_EEPROM     0x00 // EEPROM access error
#define ERROR_ROMACCESS  0x01 // cannot write to IMEM
#define ERROR_EXECUTABLE 0x02 // invalid executable format
#define ERROR_SIZE       0x04 // executable is too big
#define ERROR_CHECKSUM   0x08 // checksum error

// Scratch registers - abuse unused IRQ vectors for this ;)
#define TIMEOUT_CNT IRQVEC_GPIO

// Macros
#define xstr(a) str(a)
#define str(a) #a
#define SPI_FLASH_SEL {SPI_CT |= 1 << (SPI_FLASH_CS+SPI_CT_CS_SEL0);}

// Time constant
#define TIMER_2S	16383*2
#define TIMER_1S	16383*1
#define TIMER_0S1	16383/10
#define TIMER_20MS	16383/50

#define I2C_ADD			0x30
#define REG_START_ADD	0x00
#define PARAM_START_ADD	0x40
#define	REG_LENGTH		0x29
#define	PARAM_LENGTH	0x70

// Function prototypes
void     __attribute__((__interrupt__)) timer_irq_handler(void);
void     __attribute__((__naked__)) start_app(void);
void     print_help(void);
void     store_eeprom(void);
void     eeprom_write_word(uint32_t a, uint16_t d);
void     get_image(uint8_t src);
uint16_t get_image_word(uint8_t src);
void     __attribute__((__naked__)) system_error(uint8_t err_code);

// Function prototypes - SPI flash
uint8_t spi_flash_read_byte(uint32_t adr);
uint16_t spi_flash_read_word(void);
void 	spi_flash_set_read_1st_addr(uint32_t addr);
void    spi_flash_write_byte(uint32_t adr, uint8_t data);
void    spi_flash_erase_sector(uint32_t base_adr);
uint8_t spi_flash_read_status(void);
void    spi_flash_write_cmd(uint16_t cmd);
uint8_t spi_flash_read_1st_id(void);
void    spi_flash_adr_conv(uint32_t adr, uint16_t *hi, uint16_t *mi, uint16_t *lo);
void spi_flash_write_word(uint16_t addr,uint16_t data);
void spi_flash_set_write_1st_addr(uint16_t addr);

void update_display_clock_status(void);
void get_gnss_info(void);

void spi_flash_adr_conv(uint32_t adr, uint16_t *hi, uint16_t *mi, uint16_t *lo);


uint8_t read_i2c_bms_buffer(uint8_t i2c_add, uint8_t *buffer,uint8_t len);
uint8_t write_i2c_bms_buffer(uint8_t i2c_add, uint8_t *buffer,uint8_t len);

void parse_gnss_data(void);

void update_csac_bite(void);

uint8_t serial[7];

/* ------------------------------------------------------------
 * INFO Bootloader main
 * ------------------------------------------------------------ */
int main(void) {
	uint8_t cnt_u8;

  // ****************************************************************
  // Processor hardware initialization
  // ****************************************************************

  // stack setup
  // -> done in boot_crt0

  // Disable interrupt
  neo430_dint(); // disable global interrupts

  // disable watchdog timer
  neo430_wdt_disable();
  
  // clear status register and disable interrupts, clear interrupt buffer, enable write access to IMEM
  //asm volatile ("mov %0, r2" : : "i" ((1<<R_FLAG) | (1<<Q_FLAG)));
   asm volatile ("mov %0, r2" : : "i" (1<<Q_FLAG)); // used by bl before launching app

  // disable TRNG
  TRNG_CT = 0;

  // disable Wishbone interface
  WB32_CT = 0;

  // disable PWM
  PWM_CT = 0;

  // disable TWI
  TWI_CT = 0;

  // disable EXIRQ
  EXIRQ_CT = 0;

  // disable FREQ_GEN
  FREQ_GEN_CT = 0;

  // init GPIO
  GPIO_IRQMASK = 0; // no pin change interrupt please, thanks
  neo430_gpio_port_set(1<<STATUS_LED); // activate status LED, clear all others



  // set Baud rate & init UART control register:
  // enable UART, no IRQs
  neo430_uart_setup(BAUD_RATE);

  TMR_CT = 0; // reset timer


  neo430_dint(); // disable global interrupts

	
  neo430_spi_enable(SPI_PRSC_2); // this also resets the SPI module
	// Retrieve serial number
	cnt_u8 = 0;
	while(cnt_u8 < 6)
	{
		serial[cnt_u8] = spi_flash_read_byte(SPI_FLASH_SERIAL_ADR+cnt_u8);
		cnt_u8++;
	}
	serial[6] = 0;


  // put SPI flah into power-down mode
  spi_flash_write_cmd((uint16_t)SPI_FLASH_CMD_POWER_DOWN);
  

  // ****************************************************************
  // Show hello word
  // ****************************************************************
  neo430_gpio_pin_set(0x00);
  neo430_gpio_pin_set(0x01);
  neo430_gpio_pin_set(0x02);
  neo430_gpio_pin_set(0x05);
  neo430_gpio_pin_set(0x06);
  neo430_gpio_pin_set(0x07);
  
  
  neo430_uart_br_print("\n\nBMS I2C tester application REV "__DATE__" "__TIME__"\n");

  neo430_twi_enable(0x04);
  uint32_t i,j;  
  uint8_t i2c_data[0x60];
  uint32_t cur_meas;
  uint16_t data_u16,partial_cap,total_cap,la1_sum_msb,la0_sum_msb,ha1_sum_msb,ha1_sum_lsb,ha0_sum_msb,ha0_sum_lsb,partial_charge,total_charge;
  uint8_t buffer[11];
  
  uint8_t mode;
  
	neo430_uart_br_print("\nI2C Data : ");
		
	neo430_uart_br_print("\n");  

	uint8_t data_u8 = 0;
	
	uint32_t tick_cnt_u32 = 0;
	mode = 0;

	read_i2c_bms_buffer(I2C_ADD,&i2c_data[0],PARAM_LENGTH);
	for(i=0;i<PARAM_LENGTH;i++)
	{		
		neo430_uart_print_hex_byte(i2c_data[i]);
		if((i%8) ==7)
		{
			neo430_uart_br_print("\n");
		}
		else
		{
			neo430_uart_br_print(" ");
		}			
	}
	bms_load_coef(&i2c_data[PARAM_START_ADD]);
	
	
  while (1)
  {

		uint16_t data_u16;
		uint32_t data_u32;
		
		tick_cnt_u32++;
		
		write_i2c_bms_buffer(I2C_ADD,&mode,0x01);
		mode &= 0x7F;
		
		
		// TMR_CT = 0;
		// TMR_THRES = 0xFFFF;
		// TMR_CT = (0x6<<TMR_CT_PRSC0) | (1<<TMR_CT_EN) |  (1<<TMR_CT_RUN);	
		// while(TMR_CNT <= 0x4);
		

		
		read_i2c_bms_buffer(I2C_ADD,&i2c_data[0],REG_LENGTH);
		/*
				
		for(i=0;i<0x59;i++)
		{		
			neo430_uart_print_hex_byte(i2c_data[i]);
			if((i%8) ==7)
			{
				neo430_uart_br_print("\n");
			}
			else
			{
				neo430_uart_br_print(" ");
			}			
		}
		*/
		neo430_uart_br_print("\n$"); 

		// neo430_uart_br_print("\nctrl reg: 0x"); 
		neo430_uart_print_hex_byte(bms_get_ctrl_reg(&i2c_data[0]));

		// neo430_uart_br_print("\nElapsed_time: 0x"); 
		neo430_uart_br_print(",");       
		data_u32 = bms_get_elapsed_time(&i2c_data[0]);
		neo430_uart_print_hex_dword(data_u32);
		
		// neo430_uart_br_print("\nTotal_discharge: 0x"); 
        neo430_uart_br_print(",");       
		neo430_uart_print_hex_word(bms_get_total_discharge(&i2c_data[0]));			
	
		// neo430_uart_br_print("\nTotal_charge: 0x");
		neo430_uart_br_print(",");       
		
		neo430_uart_print_hex_word(bms_get_total_charge(&i2c_data[0]));		

		cur_meas = i2c_data[0x02] & 0xE3;
		cur_meas = cur_meas << 8;
		cur_meas += (uint32_t)i2c_data[0x01];
		
		// neo430_uart_br_print("\nmeas: ");
		neo430_uart_br_print(",");       		
		neo430_uart_print_hex_word(cur_meas);
		
		cur_meas = bms_get_current(&i2c_data[0]);
		neo430_itoa(cur_meas,0,&buffer[0]);	
	
		// neo430_uart_br_print("\nIout: ");
		neo430_uart_br_print(",");       				
		
		if (bms_get_current_flow(&i2c_data[0]) != 0)
		{
			neo430_uart_br_print("+");
		}
		else
		{
			neo430_uart_br_print("-");
		}
		neo430_uart_br_print(&buffer[0]);

		
		// neo430_uart_br_print("\nVout: ");
		neo430_uart_br_print(",");       				
	
		cur_meas = bms_get_voltage(VOUT,&i2c_data[0]);
		neo430_itoa(cur_meas,0,&buffer[0]);
		neo430_uart_br_print(&buffer[0]);
		// neo430_uart_br_print(" / ");
		neo430_uart_br_print(",");       		 		
		neo430_uart_print_hex_word(cur_meas);
		// neo430_uart_br_print("\n"); 

		// neo430_uart_br_print("Vbatt: ");
		neo430_uart_br_print(",");       				
		
		cur_meas = bms_get_voltage(VBATT,&i2c_data[0]);
		neo430_itoa(cur_meas,0,&buffer[0]);
		neo430_uart_br_print(&buffer[0]);
		// neo430_uart_br_print(" / "); 		
		neo430_uart_br_print(",");       				
		neo430_uart_print_hex_word(cur_meas);
		// neo430_uart_br_print("\n"); 
		
		
		
		// neo430_uart_br_print("Vdiff: ");
		neo430_uart_br_print(",");       				
		
		cur_meas = bms_get_voltage(VDIFF,&i2c_data[0]);
		
		neo430_itoa(cur_meas,0,&buffer[0]);
		
		neo430_uart_br_print(&buffer[0]);
		
		// neo430_uart_br_print(" / "); 
		neo430_uart_br_print(",");       				
		cur_meas = bms_get_voltage(VDIFF_RAW,&i2c_data[0]);
		neo430_uart_print_hex_word(cur_meas);		
		
		
		neo430_uart_br_print(",");       				
		data_u32 = bms_get_minut_balancing(&i2c_data[0],BALANCING_12_ADD);
		neo430_uart_print_hex_dword(data_u32);		
		neo430_uart_br_print(",");       				
		data_u32 = bms_get_minut_balancing(&i2c_data[0],BALANCING_23_ADD);
		neo430_uart_print_hex_dword(data_u32);		
		neo430_uart_br_print(",");       				
		data_u32 = bms_get_minut_balancing(&i2c_data[0],BALANCING_34_ADD);
		neo430_uart_print_hex_dword(data_u32);				
			
		
		TMR_CT = 0;
		TMR_THRES = 0xFFFF;
		TMR_CT = (0x6<<TMR_CT_PRSC0) | (1<<TMR_CT_EN) |  (1<<TMR_CT_RUN);	
		
		while(TMR_CNT <= 0x2000) //0x2000
		{
			if ((UART_RTX & (1<<UART_RTX_AVAIL)) != 0)
			{
				data_u8 = UART_RTX;
				switch(data_u8)
				{
					case 'r':
					case 'R':
					  asm volatile ("mov #0xF000, r0"); // jump to beginning of bootloader ROM
					break;
					case 'c':
					case 'C':
						mode |= 0x80;
					break;
					case '1':
						mode = 0x05;
					break;
					case '0':
						mode = 0x03;
					break;
					case 'a':
					case 'A':
						mode = 0;
					break;
				}
			}
		}
  }
}


uint8_t read_i2c_bms_buffer(uint8_t i2c_add, uint8_t *buffer,uint8_t len)
{
	uint8_t i;
	
	neo430_twi_start_trans((i2c_add<<1) | 0x01);
	neo430_twi_mack_enable();
	len--;
	while(len != 0)
	{
		neo430_twi_trans(0xFF);
		*buffer++ = neo430_twi_get_data();
		len--;
		
	}
	neo430_twi_mack_disable();
	neo430_twi_trans(0xFF);
	*buffer = neo430_twi_get_data();
	neo430_twi_generate_stop();		
}

uint8_t write_i2c_bms_buffer(uint8_t i2c_add, uint8_t *buffer,uint8_t len)
{
	uint8_t i;
	
	neo430_twi_mack_disable();
	neo430_twi_start_trans(i2c_add<<1);
	while(len != 0)
	{
		neo430_twi_trans(*buffer);
		len--;
		
	}

	neo430_twi_generate_stop();		
}





/* ------------------------------------------------------------
 * Write command to flash
 * ------------------------------------------------------------ */
void spi_flash_write_cmd(uint16_t cmd) {

  SPI_FLASH_SEL;

  neo430_spi_trans(cmd);

  neo430_spi_cs_dis();
}


/* ------------------------------------------------------------
 * Read single byte from flash (24-bit adress)
 * ------------------------------------------------------------ */
uint8_t spi_flash_read_byte(uint32_t adr) {

  uint16_t adr_lo;
  uint16_t adr_mi;
  uint16_t adr_hi;
  spi_flash_adr_conv(adr, &adr_hi, &adr_mi, &adr_lo);

  SPI_FLASH_SEL;

  neo430_spi_trans((uint16_t)SPI_FLASH_CMD_READ);
  // no masking required, SPI unit in 8 bit mode ignores upper 8 bits
  neo430_spi_trans(adr_hi);
  neo430_spi_trans(adr_mi);
  neo430_spi_trans(adr_lo);
  uint16_t data = neo430_spi_trans(0);

  neo430_spi_cs_dis();

  return (uint8_t)data;
}

/* ------------------------------------------------------------
 * Adress conversion helper
 * ------------------------------------------------------------ */
void spi_flash_adr_conv(uint32_t adr, uint16_t *hi, uint16_t *mi, uint16_t *lo) {

  uint16_t adr_hi16 = (uint16_t)(adr >> 16);
  uint16_t adr_lo16 = (uint16_t)(adr >>  0);

  *lo = adr_lo16;
  *mi = neo430_bswap(adr_lo16);
  *hi = adr_hi16;
}


