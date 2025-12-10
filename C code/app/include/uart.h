#ifndef __USART1_H
#define __USART1_H

#define UART1_RX_BUFFER_SIZE 200
#define UART1_TX_BUFFER_SIZE 25

#define UART_MAX_TX_LENGHT  50

// Definition

/*
typedef unsigned char uint8_t;
typedef char int8_t;
typedef unsigned int uint16_t;
typedef int int16_t;
typedef unsigned long uint32_t;
typedef long int32_t;
*/

void __attribute__((__interrupt__)) serial_irq_handler(void);
//void usart_rx1_int(void);

uint8_t usart_1_send_char (uint8_t data);
void usart_tx1_string(uint8_t *char_string);
void usart_tx1_write_hex(uint8_t value);
void usart_tx1_write_u8_hex(uint8_t value);
void usart_tx1_write_u16_hex(uint16_t value);
void usart_tx1_write_u32_hex(uint32_t value);
void usart_tx1_int(void);
uint8_t usart_rx1_get_u8(void);
uint8_t usart_rx1_get_level(void);
void usart_tx1_write_u8_dec(uint8_t value, uint8_t nb_digit);
void usart_tx1_write_u16_dec(uint16_t value, uint16_t nb_digit,uint8_t comma);
uint8_t display_uart_tx1_level(void);
uint8_t usart_tx1_buffer(uint8_t *char_string, uint8_t lenght);
uint16_t usart1_get_max_level(void);

#endif
