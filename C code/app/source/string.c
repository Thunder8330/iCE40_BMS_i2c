#include <neo430.h>
#include <uart.h>
#include <string.h>



uint16_t current_page = 0;

uint8_t string_binary_to_ascii(uint8_t data)
{
	if (data < 0x0A)
	{
		data += 0x30;
	}
	else
	{
		data += 0x37;
	}
	return(data);
}

uint8_t string_ascii_to_binary(uint8_t data)
{
	if ((data < 0x3A) & (data >0x2F))
	{
		data -= 0x30;
	}
	else if ((data < 0x47) & (data >0x40))
	{
		data -= 0x37;
	}
	return(data);
}

uint8_t string_asciidec_to_u8(uint8_t *buffer,uint8_t digit,uint8_t *shift)
{
    uint16_t result;
    
    result = 0;
    *shift = 0;

    while(digit != 0)
    {
        if (*buffer == '.')
        {
            buffer++;
            *shift = *shift + 1;
        }
        result *= 10;
        result += string_ascii_to_binary(*buffer++);
        *shift = *shift + 1;
        digit--;
    }
    if (result > 255)
    {
        result = 255;
    }
    
    return(result);
}

uint16_t string_asciidec_to_u16(uint8_t *buffer,uint8_t digit,uint8_t *shift)
{
    uint32_t result;
    
    result = 0;
    *shift = 0;

    while(digit != 0)
    {
        if (*buffer == '.')
        {
            buffer++;
            *shift = *shift + 1;
        }
        result *= 10;
        result += string_ascii_to_binary(*buffer++);
        *shift = *shift + 1;
        digit--;
    }
    if (result > 65535)
    {
        result = 65535;
    }
    
    return(result);
}

uint16_t string_asciihex_to_u16(uint8_t *buffer,uint8_t digit,uint8_t *shift)
{
    uint32_t result;
    
    result = 0;
    *shift = 0;

    while(digit != 0)
    {
        result = result << 4;
        result += string_ascii_to_binary(*buffer++);
        *shift = *shift + 1;
        digit--;
    }
    if (result > 0xFFFF)
    {
        result = 0xFFFF;
    }
    
    return(result);
}

uint8_t string_asciihex_to_u8(uint8_t *buffer,uint8_t digit,uint8_t *shift)
{
    uint16_t result;
    
    result = 0;
    *shift = 0;

    while(digit != 0)
    {
        result = result << 4;
        result += string_ascii_to_binary(*buffer++);
        *shift = *shift + 1;
        digit--;
    }
    if (result > 0xFF)
    {
        result = 0xFF;
    }
    
    return(result);
}

