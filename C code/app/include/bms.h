#ifndef __BMS_H__
#define DEF___BMS_H__

#define CHARGING		0x55
#define DISCHARGING		0xAA

#define VBATT			0x03
#define VOUT			0x05
#define VDIFF			0x07
#define VDIFF_RAW		0x87

#define BALANCING_12_ADD	0x1D
#define BALANCING_23_ADD	0x21
#define BALANCING_34_ADD	0x25

// Parameter linked to capacity calculation

#define DEF_LA1_PREDEC		11
#define DEF_LA1_TO_AH		200
#define DEF_LA1_POSTDEC		0

#define DEF_LA0_PREDEC		7
#define DEF_LA0_TO_AH		163
#define DEF_LA0_POSTDEC		0

#define DEF_HA1_PREDEC		2
#define DEF_HA1_TO_AH		99
#define DEF_HA1_POSTDEC		8

#define DEF_HA0_PREDEC		2
#define DEF_HA0_TO_AH		161
#define DEF_HA0_POSTDEC		5

#define DEF_CA_PREDEC		3
#define DEF_CA_TO_AH		23
#define DEF_CA_POSTDEC		8

#define DEF_I_LA1_LSB		0x0D
#define DEF_I_LA1_MSB		0x00
#define DEF_I_LA1			((I_LA1_MSB<<8) + I_LA1_LSB)
#define DEF_I_LA0_LSB		0x2C
#define DEF_I_LA0_MSB		0x00
#define DEF_I_LA0			((I_LA0_MSB<<8) + I_LA0_LSB)
#define DEF_I_HA1_LSB		0x50
#define DEF_I_HA1_MSB		0x03
#define DEF_I_HA1			((I_HA1_MSB<<8) + I_HA1_LSB)
#define DEF_I_HA0_LSB		0x43
#define DEF_I_HA0_MSB		0x2B
#define DEF_I_HA0			((I_HA0_MSB<<8) + I_HA0_LSB)

#define DEF_I_CA_LSB		0x62
#define DEF_I_CA_MSB		0x3E
#define DEF_I_CA			((I_CA_MSB<<8) + I_CA_LSB)

#define DEF_V_TO_DEC		0x1B
#define	DEF_V_DIFF			0x03	

uint16_t bms_get_total_discharge(uint8_t *i2c_buffer);
uint16_t bms_get_total_charge(uint8_t *i2c_buffer);
uint8_t bms_get_state(uint8_t *i2c_buffer);
uint16_t bms_get_voltage(uint8_t channel, uint8_t *i2c_buffer);
int32_t bms_get_current(uint8_t *i2c_buffer);
uint8_t bms_get_current_flow(uint8_t *i2c_buffer);
uint8_t bms_get_current_range(uint8_t *i2c_buffer);
uint16_t bms_get_raw_current_meas(uint8_t *i2c_buffer);
uint8_t bms_get_local_cnt(uint8_t *i2c_buffer);
uint32_t bms_get_elapsed_time(uint8_t *i2c_buffer);
uint8_t bms_get_ctrl_reg(uint8_t *i2c_buffer);
void bms_load_coef(uint8_t *buffer);
uint32_t bms_get_minut_balancing(uint8_t *i2c_buffer, uint8_t add);
#endif
