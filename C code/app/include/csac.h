#ifndef __CSAC_H
#define __CSAC_H

#define OK	0x55
#define NOK	0xAA

uint8_t csac_compute_checksum(uint8_t *buffer, uint8_t lenght);
uint8_t csac_read(uint8_t cmd, uint8_t seq_nbr, uint32_t *data);
void update_csac_bite(void);
void csac_print_bite(void);


#endif