#include <neo430.h>
#include <bms.h>

// variable linked to capacity calculation

uint8_t la1_predec;
uint8_t la1_to_ah;
uint8_t la1_postdec;

uint8_t la0_predec;
uint8_t la0_to_ah;
uint8_t la0_postdec;

uint8_t ha1_predec;
uint8_t ha1_to_ah;
uint8_t ha1_postdec;

uint8_t ha0_predec;
uint8_t ha0_to_ah;
uint8_t ha0_postdec;

uint8_t ca_predec;
uint8_t ca_to_ah;
uint8_t ca_post_dec;

uint16_t i_la1;
uint16_t i_la0;
uint16_t i_ha1;
uint16_t i_ha0;

uint16_t i_ca;

uint8_t v_to_dec;
uint8_t	v_diff;

void bms_load_coef(uint8_t *buffer)
{
	la1_predec = buffer[0x1A];
	la1_to_ah = buffer[0x1B];
	la1_postdec = buffer[0x1C];

	la0_predec = buffer[0x1D];
	la0_to_ah = buffer[0x1E];
	la0_postdec = buffer[0x1F];

	ha1_predec = buffer[0x20];
	ha1_to_ah = buffer[0x21];
	ha1_postdec = buffer[0x22];

	ha0_predec = buffer[0x23];
	ha0_to_ah = buffer[0x24];
	ha0_postdec = buffer[0x25];

	ca_predec = buffer[0x26];
	ca_to_ah = buffer[0x27];
	ca_post_dec = buffer[0x28];

	i_la1 = buffer[0x0F];
	i_la1 <<= 8;
	i_la1 += buffer[0x0E];
	i_la0 = buffer[0x11];
	i_la0 <<= 8;
	i_la0 += buffer[0x10];
	i_ha1 = buffer[0x13];
	i_ha1 <<= 8;
	i_ha1 += buffer[0x12];
	i_ha0 = buffer[0x15];
	i_ha0 <<= 8;
	i_ha0 += buffer[0x14];

	i_ca = buffer[0x17];
	i_ca <<= 8;
	i_ca += buffer[0x16];

	v_to_dec = buffer[0x18];
	v_diff = buffer[0x19];	
}

uint8_t bms_get_ctrl_reg(uint8_t *i2c_buffer)
{
	return(i2c_buffer[0x00]);
}

uint8_t bms_get_local_cnt(uint8_t *i2c_buffer)
{
	return(i2c_buffer[0x1C]);
}

uint16_t bms_get_raw_current_meas(uint8_t *i2c_buffer)
{
	uint16_t data_u16;
	
	data_u16 = i2c_buffer[0x02] & 0x03;
	data_u16 = data_u16 << 8;
	data_u16 += (uint32_t)i2c_buffer[0x01];	
	
	return(data_u16);
}

uint32_t bms_get_minut_balancing(uint8_t *i2c_buffer, uint8_t add)
{
	uint8_t i;
	uint32_t data_u32;
	
	// Get raw value
	add += 3;	// Indianess
	i2c_buffer += add;
	data_u32 = 0;
	for(i=0;i<3;i++)
	{
		data_u32 |= *i2c_buffer--;
		data_u32 = data_u32 << 8;
	}
	data_u32 |= *i2c_buffer;
	
	// Convert to minuts
	data_u32 *= 109;
	data_u32 >>= 9;
	return(data_u32);
}
	

uint8_t bms_get_current_range(uint8_t *i2c_buffer)
{
	uint8_t data_u8;
			
	data_u8 = i2c_buffer[0x02] & 0xE0;

	return(data_u8);
}
uint8_t bms_get_current_flow(uint8_t *i2c_buffer)
{
	return((i2c_buffer[0x02] & 0x20) >> 5);
}
		

int32_t bms_get_current(uint8_t *i2c_buffer)
{
	uint8_t mode_u8;
	int32_t data_s32;
	
	data_s32 = i2c_buffer[0x02] & 0xE3;
	data_s32 = data_s32 << 8;
	data_s32 += (uint32_t)i2c_buffer[0x01];
	
	data_s32 &= 0x000003FF;

	mode_u8 = i2c_buffer[0x02] & 0xE0;
	switch(mode_u8)
	{
		case 0x20:
			data_s32 *= i_ca;	// Value in  mA
			break;			
		case 0x40:
			data_s32 *= i_la1;	// Value in  uA
			data_s32 >>= 2;
			data_s32 = data_s32;
			break;
		case 0x00:
			data_s32 *= i_la0;			
			break;
		case 0xC0:
			data_s32 *= i_ha1;				
			break;
		case 0x80:
			data_s32 *= i_ha0;				
			break;
	}				

	return(data_s32);
}

uint16_t bms_get_voltage(uint8_t channel,uint8_t *i2c_buffer)
{
	uint16_t data_u16;
	
			
	
	data_u16 = i2c_buffer[(channel & 0x7F)+1];
	data_u16 = data_u16 << 8;
	data_u16 += (uint32_t)i2c_buffer[(channel & 0x7F)];	
	
	switch(channel)
	{
		case VDIFF:		
			if (data_u16 >= 0x200)
			{
				data_u16 -= 0x200;
			}
			else
			{
				data_u16 = 0x200 - data_u16;
			}
			data_u16 *= v_diff;
			break;
		case VDIFF_RAW:		
			// Nothing to do
			break;			
		case VBATT:
		case VOUT:
			data_u16 *= v_to_dec;
			break;
		default:
			data_u16 = 0xFFFF;
			break;
	}
	
	return(data_u16);
}



uint16_t bms_get_total_charge(uint8_t *i2c_buffer)
{
	uint16_t data_u16;
	uint16_t partial_charge,total_charge;
		
	total_charge = ((uint16_t)i2c_buffer[0x1B]) << 8;
	total_charge +=	i2c_buffer[0x1A];	// Get current total cap register
	
	// neo430_uart_print_hex_word(total_charge);
	// neo430_uart_br_print("|");
	
	data_u16 = i2c_buffer[0x17] << 8;
	data_u16 += i2c_buffer[0x16];
	data_u16 = data_u16 >> ca_predec;
	data_u16 = data_u16 * ca_to_ah;	
	partial_charge = data_u16 >> ca_post_dec;
	
	// neo430_uart_print_hex_word(partial_charge);
	// neo430_uart_br_print("|");
		
	return(total_charge+partial_charge);	
}


uint16_t bms_get_total_discharge(uint8_t *i2c_buffer)
{
	uint16_t data_u16;
	uint16_t total_cap, partial_cap;
	
	total_cap = (i2c_buffer[0x19] << 8) + i2c_buffer[0x18];	// Get current total cap register
	
	
	// neo430_uart_print_hex_word(total_cap);
	// neo430_uart_br_print(";");
	
	// Add partial computation	
	
	data_u16 = (uint16_t)i2c_buffer[0x0E];		// Get la1_sum_msb
	// neo430_uart_print_hex_word(data_u16);
	// neo430_uart_br_print(";");		
	data_u16 = data_u16 >> la1_predec;
	data_u16 = data_u16 * la1_to_ah;
	

	
	partial_cap = data_u16 >> la1_postdec;
	
	data_u16 = (uint16_t)i2c_buffer[0x10];		// Get la0_sum_msb
	// neo430_uart_print_hex_word(data_u16);
	// neo430_uart_br_print(";");		
	data_u16 = data_u16 >> la0_predec;
	data_u16 = data_u16 * la0_to_ah;

	partial_cap += data_u16 >> la0_postdec;
	
		
	data_u16 = ((uint16_t)i2c_buffer[0x12]) << 8;	// Get ha1_sum_msb
	data_u16 += i2c_buffer[0x11];					// Add ha1_sum_lsb
	// neo430_uart_print_hex_word(data_u16);
	// neo430_uart_br_print(";");		
	data_u16 = data_u16 >> ha1_predec;
	data_u16 = data_u16 * ha1_to_ah;
	
	partial_cap += data_u16 >> ha1_postdec;
	
	data_u16 = ((uint16_t)i2c_buffer[0x14]) << 8;	// Get ha0_sum_msb
	data_u16 += i2c_buffer[0x13];					// Add ha0_sum_lsb
	// neo430_uart_print_hex_word(data_u16);
	// neo430_uart_br_print(";");	
	data_u16 = data_u16 >> ha0_predec;
	data_u16 = data_u16 * ha0_to_ah;

	partial_cap += data_u16 >> ha0_postdec;
 
	return(total_cap + partial_cap);	
}

uint8_t bms_get_state(uint8_t *i2c_buffer)
{
	uint8_t state;
	
	if ((i2c_buffer[0x02] & 0xE0) == 0x20)
	{
		state = CHARGING;
	}
	else
	{
		state = DISCHARGING;
	}
	return(state);
}

uint32_t bms_get_elapsed_time(uint8_t *i2c_buffer)
{
	uint32_t data_u32;
	
	data_u32 = i2c_buffer[0x0C];
	data_u32 <<= 8;
	data_u32 += i2c_buffer[0x0B];
	data_u32 <<= 8;
	data_u32 += i2c_buffer[0x0A];
	data_u32 <<= 8;
	data_u32 += i2c_buffer[0x09];
	
	return(data_u32);
}

