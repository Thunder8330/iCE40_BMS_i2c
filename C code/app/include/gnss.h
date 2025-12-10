#ifndef __GPS_H
#define __GPS_H

#define OK	0x55
#define NOK	0xAA

#define GNSS_RMC_RECEIVED	0x01
#define NO_FIX				0x02
#define FIX_OK				0x04
#define GNSS_CRC_ERROR		0x08
#define RMC_RDY_TO_PARSE	0x10
#define BINARY_RDY_TO_PARSE	0x20
#define RX_ACTIVE			0x40

uint8_t retrieve_gnss_data(void);
void extract_field(uint8_t field, uint8_t *input_trame, uint8_t *output_string, uint8_t max_size);

uint8_t compute_rmc_checksum(uint8_t buff_index);
void compute_bin_checksum(uint8_t *ck_a_u8,uint8_t *ck_b_u8);
void extract_rmc_field(void);
uint8_t extract_fix(void);
uint16_t extract_date(void);
uint32_t extract_time(void);
void rmc_frame_reception(uint8_t data_u8);
void binary_frame_reception(uint8_t data_u8);
uint8_t rmc_frame_parsing(void);
uint8_t binary_frame_parsing(void);

#endif