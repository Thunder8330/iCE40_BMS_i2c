#ifndef __STRING_H
#define __STRING_H

uint8_t string_binary_to_ascii(uint8_t data);
uint8_t string_ascii_to_binary(uint8_t data);
void send_shadow_to_uart(void);

uint8_t string_asciidec_to_u8(uint8_t *buffer,uint8_t digit,uint8_t *shift);
uint16_t string_asciidec_to_u16(uint8_t *buffer,uint8_t digit,uint8_t *shift);
uint16_t string_asciihex_to_u16(uint8_t *buffer,uint8_t digit,uint8_t *shift);
uint8_t string_asciihex_to_u8(uint8_t *buffer,uint8_t digit,uint8_t *shift);

#endif
