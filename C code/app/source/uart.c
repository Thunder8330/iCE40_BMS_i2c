#include <stdint.h>
#include <neo430.h>
#include <uart.h>
//#include <string.h>


// USART 1 buffer
static uint8_t buffer_rx1[UART1_RX_BUFFER_SIZE];
static uint16_t in_rx1_ptr = 0;
static uint16_t out_rx1_ptr = 0;

static uint8_t buffer_tx1[UART1_TX_BUFFER_SIZE];
static uint16_t in_tx1_ptr = 0;

static uint16_t out_tx1_ptr = 0;

static uint16_t max_tx1_uart_level = 0;

static uint16_t usart_tx1_level = 0;
static uint16_t usart_rx1_level = 0;

// uart_status
//b7
//b6
//b5
//b4
//b3
//b2
//b1	TX Buffer overrun (no data lost)
//b0	RX Buffer overrun (data lost)

uint8_t usart1_status = 0;

uint16_t usart1_get_max_level(void)
{
    return(max_tx1_uart_level);
}

uint8_t display_uart_tx1_level(void)
{
	uint8_t value;
	value = usart_tx1_level;
//	max_tx1_uart_level = 0;
	return(value);
}


/* display a decimal value send as parameter */
/* Value : value to display */
/* nb_digit : quantity of digit to display */

void usart_tx1_write_u8_dec(uint8_t value, uint8_t nb_digit)
{
	uint8_t digit = 0;

	while ( value >= 100)
	{
		value -= 100;;
		digit++;
	}
	if (nb_digit > 2)
	{
		usart_1_send_char(0x30 + digit);
	}

	digit = 0;
	while(value >= 10)
	{
		value -= 10;
		digit++;
	}

	if (nb_digit > 1)
	{
		usart_1_send_char(0x30 + digit);
	}

	usart_1_send_char(0x30 + value);
}

void usart_tx1_write_u16_dec(uint16_t value, uint16_t nb_digit,uint8_t comma)
{

	uint8_t digit = 0;

	while ( value >= 10000)
	{
		value -= 10000;
		digit++;
	}
	if (nb_digit > 4)
	{
		usart_1_send_char(0x30 + digit);
	}
	if (comma == 4)
	{
		usart_1_send_char('.');
	}
	digit = 0;
	while(value >= 1000)
	{
		value -= 1000;
		digit++;
	}
	if (nb_digit > 3)
	{
		usart_1_send_char(0x30 + digit);
	}
	if (comma == 3)
	{
		usart_1_send_char('.');
	}

	digit = 0;
	while(value >= 100)
	{
		value -= 100;
		digit++;
	}
	if (nb_digit > 2)
	{
		usart_1_send_char(0x30 + digit);
	}
	if (comma == 2)
	{
		usart_1_send_char('.');
	}

	digit = 0;
	while(value >= 10)
	{
		value -= 10;
		digit++;
	}
	if (nb_digit > 1)
	{
		usart_1_send_char(0x30 + digit);
	}
	if (comma == 1)
	{
		usart_1_send_char('.');
	}

	usart_1_send_char(0x30 + value);

}

void usart_tx1_write_u16_hex(uint16_t value)
{
	uint8_t data;

	//usart_tx1_string((const uint8_t*)"0x");

	data = (uint8_t) (value >> 8);
	usart_tx1_write_hex(data);

	data = (uint8_t) (value & 0xFF);
	usart_tx1_write_hex(data);

	
}

void usart_tx1_write_u32_hex(uint32_t value)
{
	uint8_t data;

	usart_tx1_string((const uint8_t*)"0x");

	data = (uint8_t) (value >> 24);
	usart_tx1_write_hex(data);
	data = (uint8_t) (value >> 16);
	usart_tx1_write_hex(data);
	data = (uint8_t) (value >> 8);
	usart_tx1_write_hex(data);    

	data = (uint8_t) (value & 0xFF);
	usart_tx1_write_hex(data);

	
}

void usart_tx1_write_u8_hex(uint8_t value)
{

	//usart_tx1_string((const uint8_t*)"0x");

	usart_tx1_write_hex(value);
}


void usart_tx1_write_hex(uint8_t value)
{
	uint8_t data;
	uint8_t status = 0;

	data = value & 0xF0;
	data = data >> 4;

	//data = string_binary_to_ascii(data);

	status = usart_1_send_char(data);
	while (status == 1)
	{
		status = usart_1_send_char(data);
	}

	data = value & 0x0F;

	//data = string_binary_to_ascii(data);

	status = usart_1_send_char(data);
	while (status == 1)
	{
		status = usart_1_send_char(data);
	}
}


// Send UART_MAX_TX_LENGHT characters max
void usart_tx1_string(uint8_t *char_string)
{
	uint8_t status = 0;
	uint8_t index = 0;
	
	uint8_t ptr_index;
	
	ptr_index = 0;
	
	while( (index < UART_MAX_TX_LENGHT) && (char_string[ptr_index] != 0))
	{
		index++;
		status = usart_1_send_char(char_string[ptr_index]);
        /*
		while (status == 1)
		{
			status = usart_1_send_char(*char_string);
		}
        */
		ptr_index++;
	}
}

// Send 20 characters max
uint8_t usart_tx1_buffer(uint8_t *char_string, uint8_t lenght)
{
	uint8_t status;
    uint8_t i;
	uint8_t ret;
	
	status = 0;
	ret = 0;

    for(i=0;i<lenght;i++)
	{
		status = usart_1_send_char(char_string[i]);
		ret |= status;
		while (status == 1)
		{
			status = usart_1_send_char(char_string[i]);
			ret |= status;
		}
	}
	return(ret);
}


// Return code :
//	1 : buffer full

uint8_t usart_1_send_char(uint8_t data)
{
	uint8_t status = 0;

	// For debug
	if (usart_tx1_level > max_tx1_uart_level)	
	{
		max_tx1_uart_level = usart_tx1_level;
	}

	//Check if buffer overflow
	if (usart_tx1_level == UART1_TX_BUFFER_SIZE)
	{
		//Buffer overflow, set return value
		usart1_status |= 0x02;
    	status = 1;
	}
	else
	{
		//add byte to buffer
		buffer_tx1[in_tx1_ptr] = data;
		//set pointer to next byte of buffer
		in_tx1_ptr++;
		usart_tx1_level++;
		//check if rollover needed
		if (in_tx1_ptr == UART1_TX_BUFFER_SIZE)
		{
			in_tx1_ptr =0;
		}
		

		if ((UART_CT & (1 << UART_CT_TX_BUSY)) == 0)
		{	// Transmitter is not running.
			// Call int routine
			usart_tx1_int();
		}
		else 
		{	// Transmitter is running, activate interruption
			if ((UART_CT & (1 << UART_CT_TX_IRQ)) == 0)
			{
				UART_CT |= (1 << UART_CT_TX_IRQ);
			}
		}
	}
    	return(status);
}

uint8_t usart_rx1_get_u8(void)
{
	uint8_t data;
	if (usart_rx1_level == UART1_RX_BUFFER_SIZE)
	{
		data = 0;
	}
	else
	{
		//Retrive received byte
		data = buffer_rx1[out_rx1_ptr];
		//Set pointer to next empty buffer cell
		out_rx1_ptr++;
		usart_rx1_level--;
	
		// Check if rollover needed
		if (out_rx1_ptr == UART1_RX_BUFFER_SIZE )
		{
			out_rx1_ptr = 0;
		}
	}
	return(data);
}


uint8_t usart_rx1_get_level(void)
{
	return(usart_rx1_level);
}

void __attribute__((__interrupt__)) serial_irq_handler(void)
{
	uint16_t value;
	
	value = UART_RTX;

	if ((value & (1 << UART_RTX_AVAIL)) != 0)
	{
		neo430_gpio_pin_clr(0x00);
		//Check if buffer overflow
		if (usart_rx1_level == UART1_RX_BUFFER_SIZE)
		{
			//Buffer overflow, set return value
			usart1_status |= 0x01;
		}
		else
		{
			//Retrive received byte
			buffer_rx1[in_rx1_ptr] = (value & 0xFF);
			//Set pointer to next empty buffer cell
			in_rx1_ptr++;
			usart_rx1_level++;
		
			// Check if rollover needed
			if (in_rx1_ptr == UART1_RX_BUFFER_SIZE )
			{
				in_rx1_ptr = 0;
			}
		}
		neo430_gpio_pin_set(0x00);
	}
	
	if (((UART_CT & (1 << UART_CT_TX_BUSY)) == 0) && ((UART_CT & (1 << UART_CT_TX_IRQ)) != 0)) 
	{
		usart_tx1_int();
		//UART_CT &= ~(1 << UART_CT_TX_IRQ);
	}	

}


void usart_tx1_int(void)
{
	//Send current bytesend_buffer[5];
	UART_RTX = buffer_tx1[out_tx1_ptr] & 0xFF;
	//Set pointer to next byte to send
	out_tx1_ptr++;
	usart_tx1_level--;

	//Check if rollover needed
	if (out_tx1_ptr == UART1_TX_BUFFER_SIZE )
	{
		out_tx1_ptr = 0;
	}
	//Check if end of transmission
	if (out_tx1_ptr == in_tx1_ptr)
	{
		//turn off tx1 interrupt
		UART_CT &= ~(1 << UART_CT_TX_IRQ);
	}
}
