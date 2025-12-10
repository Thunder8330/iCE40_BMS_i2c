#include <neo430.h>
//#include <uart.h>
#include <gnss.h>
#include <string.h>
#include <date.h>

#define LEAD_SECOND_VALID_FLAG				0x1000
#define UBX_HEADER_SIZE						6u
#define UBX_NAV_TIMELS_SRCOFCURRLS			8u
#define UBX_NAV_TIMELS_CURRLS				9u
#define UBX_NAV_TIMELS_VALID				23u
#define UBX_NAV_TIMELS_CKA					24u
#define UBX_NAV_TIMELS_CKB					25u
#define UBX_NAV_TIMELS_VALID_CURRLS_FLAG	0x01

uint8_t gnss_trame[100];
uint8_t bin_trame[50];

uint8_t parsing_status_u8 = 0;

uint32_t time;
uint16_t date;
uint8_t fix = 0x00;
uint8_t init_gps = 0;

uint8_t rmc_index = 0xFF;
uint8_t rmc_parsing_index = 0xFF;

uint8_t bin_index = 0xFF;

struct date_t gps_date;

uint32_t gps_sec;
uint32_t local_sec;
uint32_t sync_sec;

uint8_t gnss_valid = 0;

uint16_t start_valid_local;
uint16_t cnt_valid_utc;

uint8_t sync_lag_u8 = 0;

uint8_t drift_meas_cnt_u8 = 0;

uint8_t compute_rmc_checksum(uint8_t buff_index)
{
	uint8_t chksum;
	uint8_t index;
	
	chksum = 0;
	// neo430_uart_br_print("\n@@");
	for(index=1;index < (buff_index-3);index++)
	{
		chksum = chksum ^ gnss_trame[index];
		// neo430_uart_putc(gnss_trame[index]);
	}
	// neo430_uart_putc('*');
	// neo430_uart_br_print("@@");
	return(chksum);
}

void compute_bin_checksum(uint8_t *ck_a_u8,uint8_t *ck_b_u8)
{
	uint8_t index;

	*ck_a_u8 = 0;
	*ck_b_u8 = 0;
	
	// neo430_uart_br_print("\n##");
	
	for(index=2;index < 30;index++)
	{
		*ck_a_u8 = *ck_a_u8 + bin_trame[index];
		*ck_b_u8 = *ck_b_u8 + *ck_a_u8;
		// neo430_uart_putc(bin_trame[index]);
	}	

}

void rmc_frame_reception(uint8_t data_u8)
{
	// If start of frame, set index to 1st byte buffer
	if (data_u8 == '$')
	{
		rmc_index = 0;
	}
	
	if (rmc_index != 0xFF)
	{
		// Latch new data in buffer
		gnss_trame[rmc_index] = data_u8;
		rmc_index++;
		// Enough data received to identify frame
		if (rmc_index == 6)
		{
			if (gnss_trame[3] == 'R' && gnss_trame[4] == 'M' && gnss_trame[5] == 'C')				
			{
				// Valid RMC frame received, go on
			}
			else
			{
				// Not an RMC frame, discard
				rmc_index = 0xFF;
			}
		}
		// Check if end of frame append
		if ( (rmc_index > 5) && (gnss_trame[rmc_index-3] == '*') )				
		{
			// Full RMC frame received.
			// set flag
			// neo430_uart_br_print("\n#");
			// neo430_uart_putc(gnss_trame[rmc_parsing_index-2]);
			// neo430_uart_putc(gnss_trame[rmc_parsing_index-1]);
			// neo430_uart_br_print("#");			
			parsing_status_u8 |= RMC_RDY_TO_PARSE;
			// neo430_uart_br_print("\nRMC OK\n");
						
		}
		
		// in case of buffer overflow
		if ( (rmc_index > 98) && (rmc_index != 0xFF) )
		{
			rmc_index = 0xFF;
		}				
	}	
}
uint8_t rmc_frame_parsing(void)
{
	uint8_t status_u8;
	uint8_t received_chksum;
	
	status_u8 = 0;
	received_chksum = string_asciihex_to_u8(&gnss_trame[rmc_index-2],2,NULL);
			
	// compute checksum
	if (compute_rmc_checksum(rmc_index) == received_chksum)
	{
		// neo430_uart_br_print("\nCHK SUM OK\n");
		extract_rmc_field();
		status_u8 |= GNSS_RMC_RECEIVED;
		if (fix == 'A')
		{
			status_u8 |= FIX_OK;	
			// neo430_uart_br_print("\nFIX OK\n");
		}
		// neo430_uart_br_print("\nRMC PARSED\n");
	}
	else
	{
		status_u8 |= GNSS_CRC_ERROR;
		// neo430_uart_br_print("\nRMC CHKSUM ERROR!!! value = \n");
		
	}
	// Reset index, look for next frame
	rmc_index = 0xFF;
	parsing_status_u8 &= ~RMC_RDY_TO_PARSE;
	return(status_u8);
}

void binary_frame_reception(uint8_t data_u8)
{
		
	// If start of frame, set index to 1st byte buffer
	if (data_u8 == 0xB5)
	{
		bin_index = 0;
	}
	
	if (bin_index != 0xFF)
	{
	
		// Latch new data in buffer
		bin_trame[bin_index] = data_u8;
		// Enough data received to identify frame
 		if (bin_index == 3)
		{
			if (bin_trame[1] == 0x62 && bin_trame[2] == 0x01 && bin_trame[3] == 0x26)				
			{
				// Valid binary frame header received, go on
			}
			else
			{
				// Not a binary frame, discard
				bin_index = 0xFF;
			}
		}
		// Check if end of frame append
		if (bin_index > 32)
		{
			parsing_status_u8 |= BINARY_RDY_TO_PARSE;

		}
		
		// in case of buffer overflow
		if ( (bin_index > 48) && (bin_index != 0xFF) )
		{
			bin_index = 0xFF;
		}	
		bin_index++;		
	}

}

uint8_t binary_frame_parsing(void)
{
	uint8_t ck_a_u8;
	uint8_t ck_b_u8;
	
	uint16_t lsdata_u16;
	
	compute_bin_checksum(&ck_a_u8,&ck_b_u8);
	
	if ((ck_a_u8 == bin_trame[UBX_HEADER_SIZE+UBX_NAV_TIMELS_CKA]) && (ck_b_u8 == bin_trame[UBX_HEADER_SIZE+UBX_NAV_TIMELS_CKB]))
	{
		lsdata_u16 = (uint16_t)bin_trame[UBX_HEADER_SIZE+UBX_NAV_TIMELS_SRCOFCURRLS];
		lsdata_u16 = lsdata_u16 << 8;
		lsdata_u16 += (uint16_t)bin_trame[UBX_HEADER_SIZE+UBX_NAV_TIMELS_CURRLS];
		
		CFU_REG2 = lsdata_u16;
		
		if ((bin_trame[UBX_HEADER_SIZE+UBX_NAV_TIMELS_VALID] & UBX_NAV_TIMELS_VALID_CURRLS_FLAG) == 0)
		{
			// Leap second not valid
			CFU_REG0 &= ~LEAD_SECOND_VALID_FLAG;
		}
		else
		{
			// Leap second valid
			CFU_REG0 |= LEAD_SECOND_VALID_FLAG;
		}
	}
	

	
	bin_index = 0xFF;
	parsing_status_u8 &= ~BINARY_RDY_TO_PARSE;	
	
	return(0);
}

uint8_t retrieve_gnss_data(void)
{
	uint8_t data_u8;
	uint16_t data_u16;
	uint8_t status_u8;
	
	status_u8 = 0;
	

	
	// Update UART RX buffer
	data_u16 = UART1_RTX;
	if ((data_u16 & (1 << UART_RTX_AVAIL)) != 0)
	{

		data_u8 = (uint8_t)(data_u16 & 0x00FF);
		
		
		// Parse rmc frame
		if ((parsing_status_u8 & RMC_RDY_TO_PARSE) == 0)
		{
			rmc_frame_reception(data_u8);
		}
		
		// Parse binary frame
		if ((parsing_status_u8 & BINARY_RDY_TO_PARSE) == 0)
		{		
			binary_frame_reception(data_u8);
		}
		
		status_u8 = RX_ACTIVE; 
	}


	return(status_u8);
}

void extract_field(uint8_t field, uint8_t *input_trame, uint8_t *output_string, uint8_t max_size)
{
	uint8_t i;
	uint8_t current_field;
	//TODO issue when output buffer overflow
	i = 0;
	current_field = 0;
	max_size--;
	while ( (i<255) && (current_field != field) )
	{
		if (*input_trame != ',')
		{
			i++;
			input_trame++;
		}
		else
		{
			i++; 
			input_trame++;
			current_field++;
		}
	}
	while ( (i<255) && (*input_trame != ',') && (max_size != 0))
	{
		*output_string = *input_trame;
		output_string++;
		max_size--;
		input_trame++;
	}
	*output_string = '\0';
}

uint8_t extract_fix(void)
{
	uint8_t data8;
	uint8_t buffer[3];

	extract_field(2,&gnss_trame[1],&buffer[0],3);
	if (buffer[1] == 0)
	{
		if(buffer[0] == 'A')
		{
			data8 = 'A';
		}
		else if(buffer[0] == 'A')
		{
			data8 = 'V';
		}
		else
		{
			data8 = 'V';
		}
	}
	else
	{
		data8 = 'V';
	}
	return(data8);
}

uint16_t extract_date(void)
{
	uint8_t buffer[8];
	uint16_t value;
	uint8_t data8;

	extract_field(9,&gnss_trame[1],buffer,8);
	
	if (buffer[0] == '\0')
	{
		// Field is empty
		value = 1;
		gps_date.day = 0;
		gps_date.month = 0;
		gps_date.year = 0;
	}
	else
	{
		// Extract day
		value = (uint32_t)string_ascii_to_binary(buffer[1]);
		data8 = (uint32_t)string_ascii_to_binary(buffer[0]);
		value += (uint32_t)data8 * 10;
		
		gps_date.day = value;

		// extract month
		value = (uint32_t)string_ascii_to_binary(buffer[3]);
		data8 = (uint32_t)string_ascii_to_binary(buffer[2]);
		value += (uint32_t)data8 * 10;
		
		gps_date.month = value;

		// extract year
		value = (uint32_t)string_ascii_to_binary(buffer[5]);
		data8 = (uint32_t)string_ascii_to_binary(buffer[4]);
		value += (uint32_t)data8 * 10;	
		value += 2000;
		
		gps_date.year = value;
		
		value = 0;
	}
	return(value);
}


uint32_t extract_time(void)
{
	uint8_t buffer[12];
	uint16_t value;
	uint8_t data8;

	extract_field(1,&gnss_trame[1],buffer,12);
	
	if (buffer[0] == '\0')
	{
		// Field is empty
		value = 1;
		gps_date.sec = 0;
		gps_date.min = 0;
		gps_date.hour = 0;
	}
	else
	{	
		// Extract seconds
		value = (uint32_t)string_ascii_to_binary(buffer[5]);
		data8 = (uint32_t)string_ascii_to_binary(buffer[4]);
		value += (uint32_t)data8 * 10;
		
		gps_date.sec = value;

		// extract minutes
		data8 = (uint32_t)string_ascii_to_binary(buffer[3]);
		value = (uint32_t)data8;
		data8 = (uint32_t)string_ascii_to_binary(buffer[2]);
		value += (uint32_t)data8 * 10;	
		
		gps_date.min = value;

		// extract hours
		data8 = (uint32_t)string_ascii_to_binary(buffer[1]);
		value = (uint32_t)data8;
		data8 = (uint32_t)string_ascii_to_binary(buffer[0]);
		value += (uint32_t)data8 * 10;
		
		gps_date.hour = value;
		
		value = 0;
	}

	return(value);
}

void extract_rmc_field(void)
{
	
	fix = extract_fix();
	if (fix == 'A')
	{
		// Parse GNSS Data
		//neo430_uart_br_print("Fix OK,");
		time = extract_time();
		date = extract_date();
			
				
		if ((time + date) == 0)
		{
			gps_sec = date2sec(&gps_date);
						
			if ((CFU_REG0 & 0x0030) == 0x30)
			{
				gnss_valid = 2;
			}
			else
			{
				gnss_valid = 0;
			}
		}
		else
		{
			gps_sec = 0;
			// neo430_uart_br_print("NO DATE,");
		}

		// Clock not running, load GNSS date to Register
		gps_sec++;	// Is compensaton needed (value is for next or previous pps ?)
		CFU_REG7 = (uint16_t)(gps_sec >> 16);
		CFU_REG6 = (uint16_t)(gps_sec & 0x0000FFFF);		
	
		// neo430_uart_br_print("$$");
		// neo430_uart_print_hex_word((uint16_t)(gps_sec & 0x0000FFFF));
		// neo430_uart_br_print("$$");
		
		// Update local registers
		if (((CFU_REG0 & 0x0008) == 0) && (gnss_valid == 2))
		{

			// neo430_uart_br_print("rdy_to_sync..");
			drift_meas_cnt_u8 = 0;
			neo430_gpio_pin_set(0x07);
			if (sync_lag_u8 == 5)
			{
				sync_lag_u8++;
				CFU_REG0 |= 0x0002;		
				// neo430_uart_br_print("#SYNC#");			
			}
			else if (sync_lag_u8 > 5)
			{			
			}
			else			
			{
				sync_lag_u8++;
			}
		}
		else if (gnss_valid == 2)
		{
			// neo430_uart_br_print("sync!");
			neo430_gpio_pin_clr(0x07);
			if (drift_meas_cnt_u8 < 10)
			{
				if (drift_meas_cnt_u8 == 5)
				{
					if ((CFU_REG0 & 0x0100) != 0)
					{
						drift_meas_cnt_u8++;
						// neo430_uart_br_print("Start drift meas!");						
					}
					else
					{
						CFU_REG0 |= 0x0080;
					}
						
				}
				else if (drift_meas_cnt_u8 == 6)
				{
					if ((CFU_REG0 & 0x0100) == 0)
					{
						drift_meas_cnt_u8++;
						// neo430_uart_br_print("end drift meas");
					}
				}
				else if (drift_meas_cnt_u8 == 9)
				{
					drift_meas_cnt_u8 = 0;;

				}				
				else
				{
					drift_meas_cnt_u8++;
				}
				
			}

		}
		else
		{
			// neo430_uart_br_print("sync?");
			neo430_gpio_pin_set(0x07);
		}


	}
	else
	{
		sync_lag_u8 = 0;
		// neo430_uart_br_print("No Fix,");				
	}
}