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
#include <stdint.h>
#include <neo430.h>
#include <csac.h>

// Time constant
#define TIMER_2S	16383*2
#define TIMER_1S	16383*1
#define TIMER_0S1	16383/10
#define TIMER_20MS	16383/50

#define CSAC_SN_CMD					0x43
#define CSAC_FW_CMD 				0x44
#define CSAC_AUTO_START_CMD			0x45
#define CSAC_ALARM_CMD				0x46
#define CSAC_PCBA_TEMP_CMD			0x48
#define CSAC_VAP_CEL_POWER_CMD		0x4A
#define CSAC_HEATER_POWER_CMD		0x4D
#define CSAC_TIME_SINCE_LOCK_CMD	0x5C
#define CSAC_BITE_CMD				0x61

#define CSAC_RDY_FLAG				0x2000

/* -- CSAC Global parameters -- */

uint32_t csac_sn_u32;
uint32_t csac_fw_u32;
uint32_t csac_alarm_u32;
uint32_t csac_auto_start_stage_u32;
uint32_t csac_pcba_temp_u32;
uint32_t csac_vapor_cell_power_u32;
uint32_t csac_heater_power_u32;
uint32_t csac_time_since_lock_u32;
uint32_t csac_bite_state_u32;


	

/*	-- CSAC BITE --
	Transmitted command is always the same lenght:
	Writing 11 bytes : Header (4 bytes) - Sequence number (1 byte) - Command Id (1 byte) - Data (4 bytes) - Checksum (1 byte)
	Reading  7 bytes : Header (4 bytes) - Sequence number (1 byte) - Command Id (1 byte) - Checksum (1 byte)
	
	Answer is also fixed lenght :
	Answer to write  6 bytes : Header (4 bytes) - Sequence number (1 byte) - Checksum (1 byte)
	Answer to Read  10 bytes : Header (4 bytes) - Sequence number (1 byte) - Data (4 bytes) - Checksum (1 byte)
	NACK			 6 bytes : Header (4 bytes) - Sequence number (1 byte) - Checksum (1 byte)
*/

uint8_t csac_compute_checksum(uint8_t *buffer, uint8_t lenght)
{
	uint8_t chksum;
	uint8_t index;
	
	chksum = 0xFF;
	// neo430_uart_br_print("\n@@");
	for(index=0;index < lenght;index++)
	{
		chksum = chksum ^ *buffer++;
	}

	return(chksum);	
}

uint8_t csac_read(uint8_t cmd, uint8_t seq_nbr, uint32_t *data)
{
	uint8_t tx_buffer[8];
	uint8_t rx_buffer[11];
	uint16_t data_u16;
	
	uint8_t status_u8;
	uint8_t rx_index;
	
	status_u8 = 0;

// Whole transaction time-out (shall not last more than 100 ms)
	TMR_CT = 0; // reset timer	
	TMR_CT = (1<<TMR_CT_EN) | (0x03<<TMR_CT_PRSC0) | (1<<TMR_CT_RUN);		
	
	tx_buffer[0] = 0xAA;
	tx_buffer[1] = 0xAA;
	tx_buffer[2] = 0xAA;
	tx_buffer[3] = 0x01;
	tx_buffer[4] = seq_nbr;
	tx_buffer[5] = cmd;
	tx_buffer[6] = csac_compute_checksum(&tx_buffer[4],2);
	tx_buffer[7] = 0;
	
	neo430_uart2_br_print((char *)&tx_buffer[0]);
	
	rx_index = 0;
	while((TMR_CNT < TIMER_20MS) && (rx_index < 10))
	{
		data_u16 = UART2_RTX;
		if ((data_u16 & (1 << UART_RTX_AVAIL)) != 0)
		{
			rx_buffer[rx_index] = (uint8_t)data_u16;
			rx_index++;
		}
	}	
	if (TMR_CNT > TIMER_20MS)
	{
		// Request fail, Nack answer
		status_u8 |= 0x08;
	}
	
	// Check answer type
	if (rx_buffer[3] != 0x03)
	{
		// Request fail, Nack answer
		status_u8 |= 0x01;
	}
	// Check sequence number
	if (rx_buffer[4] != seq_nbr)
	{
		// incorrect sequence number
		status_u8 |= 0x02;
	}
	// Check sequence number
	if (rx_buffer[9] != csac_compute_checksum(&rx_buffer[3],6))
	{
		// incorrect checksum
		status_u8 |= 0x04;
		neo430_uart_br_print("\nread=");
		neo430_uart_print_hex_byte(rx_buffer[9]);
		neo430_uart_br_print("\ncomp=");
		neo430_uart_print_hex_byte(csac_compute_checksum(&rx_buffer[3],6));		
	}	

			
	if (status_u8 == 0)	
	{
		// Good sequence number, fill data field
		*data = (uint32_t)rx_buffer[8];
		*data <<= 8;
		*data += (uint32_t)rx_buffer[7];			
		*data <<= 8;
		*data += (uint32_t)rx_buffer[6];				
		*data <<= 8;
		*data += (uint32_t)rx_buffer[5];			
	}
			
	return(status_u8);
}



void update_csac_bite(void)
{
	uint8_t status_u8;
	
	status_u8 = csac_read(CSAC_SN_CMD,0x01,&csac_sn_u32);
	status_u8 |= csac_read(CSAC_FW_CMD,0x01,&csac_fw_u32);
	status_u8 |= csac_read(CSAC_AUTO_START_CMD,0x01,&csac_auto_start_stage_u32);
	status_u8 |= csac_read(CSAC_ALARM_CMD,0x01,&csac_alarm_u32);
	status_u8 |= csac_read(CSAC_PCBA_TEMP_CMD,0x01,&csac_pcba_temp_u32);
	status_u8 |= csac_read(CSAC_VAP_CEL_POWER_CMD,0x01,&csac_vapor_cell_power_u32);
	status_u8 |= csac_read(CSAC_HEATER_POWER_CMD,0x01,&csac_heater_power_u32);
	status_u8 |= csac_read(CSAC_TIME_SINCE_LOCK_CMD,0x01,&csac_time_since_lock_u32);
	status_u8 |= csac_read(CSAC_BITE_CMD,0x01,&csac_bite_state_u32);
	
	csac_alarm_u32 |= csac_bite_state_u32 << 8;
	
	if (csac_alarm_u32 == 0)
	{
		CFU_REG0 |= CSAC_RDY_FLAG;
	}
	else
	{
		CFU_REG0 &= ~CSAC_RDY_FLAG;
	}
	
	if (status_u8)
	{
		neo430_uart_br_print("\ncsac read err =");	
		neo430_uart_print_hex_byte(status_u8);		
	}
	
}

void csac_print_bite(void)
{
	neo430_uart_br_print(";");
	neo430_uart_print_hex_dword(csac_sn_u32);	
	neo430_uart_br_print(",");
	neo430_uart_print_hex_dword(csac_fw_u32);	
	neo430_uart_br_print(",");
	neo430_uart_print_hex_dword(csac_auto_start_stage_u32);		
	neo430_uart_br_print(",");
	neo430_uart_print_hex_dword(csac_alarm_u32);	
	neo430_uart_br_print(",");		
	neo430_uart_print_hex_dword(csac_pcba_temp_u32);	
	neo430_uart_br_print(",");		
	neo430_uart_print_hex_dword(csac_vapor_cell_power_u32);	
	neo430_uart_br_print(",");
	neo430_uart_print_hex_dword(csac_heater_power_u32);	
	neo430_uart_br_print(",");		
	neo430_uart_print_hex_dword(csac_time_since_lock_u32);	
	neo430_uart_br_print("#");	
}

