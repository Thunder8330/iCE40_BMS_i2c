
main.elf:     file format elf32-msp430


Disassembly of section .text:

00000000 <__crt0_begin>:
   0:	38 40 00 c0 	mov	#-16384,r8	;#0xc000
   4:	11 42 fa ff 	mov	&0xfffa,r1	;0xfffa
   8:	02 43       	clr	r2		;
   a:	01 58       	add	r8,	r1	;
   c:	21 83       	decd	r1		;
   e:	b2 40 00 47 	mov	#18176,	&0xffb8	;#0x4700
  12:	b8 ff 
  14:	39 40 80 ff 	mov	#-128,	r9	;#0xff80

00000018 <__crt0_clr_io>:
  18:	09 93       	cmp	#0,	r9	;r3 As==00
  1a:	04 24       	jz	$+10     	;abs 0x24
  1c:	89 43 00 00 	mov	#0,	0(r9)	;r3 As==00
  20:	29 53       	incd	r9		;
  22:	fa 3f       	jmp	$-10     	;abs 0x18

00000024 <__crt0_clr_dmem>:
  24:	01 98       	cmp	r8,	r1	;
  26:	04 24       	jz	$+10     	;abs 0x30
  28:	88 43 00 00 	mov	#0,	0(r8)	;r3 As==00
  2c:	28 53       	incd	r8		;
  2e:	fa 3f       	jmp	$-10     	;abs 0x24

00000030 <__crt0_clr_dmem_end>:
  30:	35 40 06 0f 	mov	#3846,	r5	;#0x0f06
  34:	36 40 06 0f 	mov	#3846,	r6	;#0x0f06
  38:	37 40 08 c0 	mov	#-16376,r7	;#0xc008

0000003c <__crt0_cpy_data>:
  3c:	06 95       	cmp	r5,	r6	;
  3e:	04 24       	jz	$+10     	;abs 0x48
  40:	b7 45 00 00 	mov	@r5+,	0(r7)	;
  44:	27 53       	incd	r7		;
  46:	fa 3f       	jmp	$-10     	;abs 0x3c

00000048 <__crt0_cpy_data_end>:
  48:	32 40 00 40 	mov	#16384,	r2	;#0x4000
  4c:	04 43       	clr	r4		;
  4e:	0a 43       	clr	r10		;
  50:	0b 43       	clr	r11		;
  52:	0c 43       	clr	r12		;
  54:	0d 43       	clr	r13		;
  56:	0e 43       	clr	r14		;
  58:	0f 43       	clr	r15		;

0000005a <__crt0_start_main>:
  5a:	b0 12 9a 01 	call	#410		;#0x019a

0000005e <__crt0_this_is_the_end>:
  5e:	02 43       	clr	r2		;
  60:	b2 40 00 47 	mov	#18176,	&0xffb8	;#0x4700
  64:	b8 ff 
  66:	32 40 10 00 	mov	#16,	r2	;#0x0010
  6a:	03 43       	nop			

0000006c <read_i2c_bms_buffer>:
  6c:	0a 12       	push	r10		;
  6e:	09 12       	push	r9		;
  70:	08 12       	push	r8		;
  72:	07 12       	push	r7		;
  74:	06 12       	push	r6		;
  76:	05 12       	push	r5		;
  78:	04 12       	push	r4		;
  7a:	3c f0 ff 00 	and	#255,	r12	;#0x00ff
  7e:	08 4d       	mov	r13,	r8	;
  80:	49 4e       	mov.b	r14,	r9	;
  82:	0c 5c       	rla	r12		;
  84:	5c d3       	bis.b	#1,	r12	;r3 As==01
  86:	b0 12 4e 0a 	call	#2638		;#0x0a4e
  8a:	b0 12 f6 09 	call	#2550		;#0x09f6
  8e:	79 53       	add.b	#-1,	r9	;r3 As==11
  90:	4a 49       	mov.b	r9,	r10	;
  92:	04 48       	mov	r8,	r4	;
  94:	09 4a       	mov	r10,	r9	;
  96:	36 40 06 0a 	mov	#2566,	r6	;#0x0a06
  9a:	37 40 28 0a 	mov	#2600,	r7	;#0x0a28
  9e:	75 43       	mov.b	#-1,	r5	;r3 As==11

000000a0 <.L2>:
  a0:	09 93       	cmp	#0,	r9	;r3 As==00
  a2:	0c 20       	jnz	$+26     	;abs 0xbc
  a4:	0a 58       	add	r8,	r10	;
  a6:	b0 12 fe 09 	call	#2558		;#0x09fe
  aa:	7c 43       	mov.b	#-1,	r12	;r3 As==11
  ac:	86 12       	call	r6		;
  ae:	87 12       	call	r7		;
  b0:	ca 4c 00 00 	mov.b	r12,	0(r10)	;
  b4:	b0 12 2e 0a 	call	#2606		;#0x0a2e
  b8:	30 40 b2 0d 	br	#0x0db2		;

000000bc <.L3>:
  bc:	4c 45       	mov.b	r5,	r12	;
  be:	86 12       	call	r6		;
  c0:	87 12       	call	r7		;
  c2:	c4 4c 00 00 	mov.b	r12,	0(r4)	;
  c6:	79 53       	add.b	#-1,	r9	;r3 As==11
  c8:	39 f0 ff 00 	and	#255,	r9	;#0x00ff
  cc:	14 53       	inc	r4		;
  ce:	30 40 a0 00 	br	#0x00a0		;

000000d2 <write_i2c_bms_buffer>:
  d2:	0a 12       	push	r10		;
  d4:	09 12       	push	r9		;
  d6:	08 12       	push	r8		;
  d8:	49 4c       	mov.b	r12,	r9	;
  da:	08 4d       	mov	r13,	r8	;
  dc:	4a 4e       	mov.b	r14,	r10	;
  de:	b0 12 fe 09 	call	#2558		;#0x09fe
  e2:	4c 49       	mov.b	r9,	r12	;
  e4:	4c 59       	add.b	r9,	r12	;
  e6:	b0 12 4e 0a 	call	#2638		;#0x0a4e
  ea:	39 40 06 0a 	mov	#2566,	r9	;#0x0a06

000000ee <.L5>:
  ee:	0a 93       	cmp	#0,	r10	;r3 As==00
  f0:	04 20       	jnz	$+10     	;abs 0xfa
  f2:	b0 12 2e 0a 	call	#2606		;#0x0a2e
  f6:	30 40 ba 0d 	br	#0x0dba		;

000000fa <.L6>:
  fa:	6c 48       	mov.b	@r8,	r12	;
  fc:	89 12       	call	r9		;
  fe:	7a 53       	add.b	#-1,	r10	;r3 As==11
 100:	3a f0 ff 00 	and	#255,	r10	;#0x00ff
 104:	30 40 ee 00 	br	#0x00ee		;

00000108 <spi_flash_write_cmd>:
 108:	92 d3 ac ff 	bis	#1,	&0xffac	;r3 As==01
 10c:	b0 12 bc 0c 	call	#3260		;#0x0cbc
 110:	b0 12 b4 0c 	call	#3252		;#0x0cb4
 114:	30 41       	ret			

00000116 <spi_flash_adr_conv>:
 116:	0a 12       	push	r10		;
 118:	09 12       	push	r9		;
 11a:	08 12       	push	r8		;
 11c:	21 83       	decd	r1		;
 11e:	0a 4c       	mov	r12,	r10	;
 120:	09 4e       	mov	r14,	r9	;
 122:	08 4f       	mov	r15,	r8	;
 124:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
 128:	8e 4c 00 00 	mov	r12,	0(r14)	;
 12c:	81 4d 00 00 	mov	r13,	0(r1)	;
 130:	b0 12 fa 0c 	call	#3322		;#0x0cfa
 134:	88 4c 00 00 	mov	r12,	0(r8)	;
 138:	0c 4a       	mov	r10,	r12	;
 13a:	2d 41       	mov	@r1,	r13	;
 13c:	7e 40 10 00 	mov.b	#16,	r14	;#0x0010
 140:	b0 12 ea 0d 	call	#3562		;#0x0dea
 144:	89 4c 00 00 	mov	r12,	0(r9)	;
 148:	21 53       	incd	r1		;
 14a:	30 40 ba 0d 	br	#0x0dba		;

0000014e <spi_flash_read_byte>:
 14e:	0a 12       	push	r10		;
 150:	31 82       	sub	#8,	r1	;r2 As==11
 152:	6e 43       	mov.b	#2,	r14	;r3 As==10
 154:	0e 51       	add	r1,	r14	;
 156:	81 4e 00 00 	mov	r14,	0(r1)	;
 15a:	0f 41       	mov	r1,	r15	;
 15c:	2f 52       	add	#4,	r15	;r2 As==10
 15e:	0e 41       	mov	r1,	r14	;
 160:	3e 50 06 00 	add	#6,	r14	;
 164:	b0 12 16 01 	call	#278		;#0x0116
 168:	92 d3 ac ff 	bis	#1,	&0xffac	;r3 As==01
 16c:	3a 40 bc 0c 	mov	#3260,	r10	;#0x0cbc
 170:	7c 40 03 00 	mov.b	#3,	r12	;
 174:	8a 12       	call	r10		;
 176:	1c 41 06 00 	mov	6(r1),	r12	;
 17a:	8a 12       	call	r10		;
 17c:	1c 41 04 00 	mov	4(r1),	r12	;
 180:	8a 12       	call	r10		;
 182:	1c 41 02 00 	mov	2(r1),	r12	;
 186:	8a 12       	call	r10		;
 188:	4c 43       	clr.b	r12		;
 18a:	8a 12       	call	r10		;
 18c:	0a 4c       	mov	r12,	r10	;
 18e:	b0 12 b4 0c 	call	#3252		;#0x0cb4
 192:	4c 4a       	mov.b	r10,	r12	;
 194:	31 52       	add	#8,	r1	;r2 As==11
 196:	3a 41       	pop	r10		;
 198:	30 41       	ret			

0000019a <main>:
 19a:	0a 12       	push	r10		;
 19c:	09 12       	push	r9		;
 19e:	08 12       	push	r8		;
 1a0:	07 12       	push	r7		;
 1a2:	06 12       	push	r6		;
 1a4:	05 12       	push	r5		;
 1a6:	04 12       	push	r4		;
 1a8:	31 80 6c 00 	sub	#108,	r1	;#0x006c
 1ac:	3a 40 f4 0c 	mov	#3316,	r10	;#0x0cf4
 1b0:	8a 12       	call	r10		;
 1b2:	b0 12 fe 0c 	call	#3326		;#0x0cfe
 1b6:	32 40 00 40 	mov	#16384,	r2	;#0x4000
 1ba:	82 43 ec ff 	mov	#0,	&0xffec	;r3 As==00
 1be:	82 43 90 ff 	mov	#0,	&0xff90	;r3 As==00
 1c2:	82 43 e0 ff 	mov	#0,	&0xffe0	;r3 As==00
 1c6:	82 43 e8 ff 	mov	#0,	&0xffe8	;r3 As==00
 1ca:	82 43 ee ff 	mov	#0,	&0xffee	;r3 As==00
 1ce:	82 43 88 ff 	mov	#0,	&0xff88	;r3 As==00
 1d2:	82 43 b0 ff 	mov	#0,	&0xffb0	;r3 As==00
 1d6:	5c 43       	mov.b	#1,	r12	;r3 As==01
 1d8:	b0 12 ee 0c 	call	#3310		;#0x0cee
 1dc:	3c 40 00 4b 	mov	#19200,	r12	;#0x4b00
 1e0:	4d 43       	clr.b	r13		;
 1e2:	b0 12 76 0a 	call	#2678		;#0x0a76
 1e6:	82 43 b8 ff 	mov	#0,	&0xffb8	;r3 As==00
 1ea:	8a 12       	call	r10		;
 1ec:	4c 43       	clr.b	r12		;
 1ee:	b0 12 8c 0c 	call	#3212		;#0x0c8c
 1f2:	48 43       	clr.b	r8		;
 1f4:	69 42       	mov.b	#4,	r9	;r2 As==10
 1f6:	3a 40 4e 01 	mov	#334,	r10	;#0x014e
 1fa:	35 40 08 c0 	mov	#-16376,r5	;#0xc008

000001fe <.L41>:
 1fe:	0c 48       	mov	r8,	r12	;
 200:	0d 49       	mov	r9,	r13	;
 202:	8a 12       	call	r10		;
 204:	0d 45       	mov	r5,	r13	;
 206:	0d 58       	add	r8,	r13	;
 208:	cd 4c 00 00 	mov.b	r12,	0(r13)	;
 20c:	18 53       	inc	r8		;
 20e:	09 63       	adc	r9		;
 210:	38 90 06 00 	cmp	#6,	r8	;
 214:	f4 23       	jnz	$-22     	;abs 0x1fe
 216:	29 92       	cmp	#4,	r9	;r2 As==10
 218:	f2 23       	jnz	$-26     	;abs 0x1fe
 21a:	c2 43 0e c0 	mov.b	#0,	&0xc00e	;r3 As==00
 21e:	7c 40 b9 00 	mov.b	#185,	r12	;#0x00b9
 222:	b0 12 08 01 	call	#264		;#0x0108
 226:	3a 40 d2 0c 	mov	#3282,	r10	;#0x0cd2
 22a:	4c 43       	clr.b	r12		;
 22c:	8a 12       	call	r10		;
 22e:	5c 43       	mov.b	#1,	r12	;r3 As==01
 230:	8a 12       	call	r10		;
 232:	6c 43       	mov.b	#2,	r12	;r3 As==10
 234:	8a 12       	call	r10		;
 236:	7c 40 05 00 	mov.b	#5,	r12	;
 23a:	8a 12       	call	r10		;
 23c:	4c 48       	mov.b	r8,	r12	;
 23e:	8a 12       	call	r10		;
 240:	7c 40 07 00 	mov.b	#7,	r12	;
 244:	8a 12       	call	r10		;
 246:	3a 40 0a 0b 	mov	#2826,	r10	;#0x0b0a
 24a:	3c 40 a6 0e 	mov	#3750,	r12	;#0x0ea6
 24e:	8a 12       	call	r10		;
 250:	4c 49       	mov.b	r9,	r12	;
 252:	b0 12 da 09 	call	#2522		;#0x09da
 256:	3c 40 dd 0e 	mov	#3805,	r12	;#0x0edd
 25a:	8a 12       	call	r10		;
 25c:	3c 40 ea 0e 	mov	#3818,	r12	;#0x0eea
 260:	8a 12       	call	r10		;
 262:	c1 43 00 00 	mov.b	#0,	0(r1)	;r3 As==00
 266:	7e 40 70 00 	mov.b	#112,	r14	;#0x0070
 26a:	0d 41       	mov	r1,	r13	;
 26c:	3d 50 0c 00 	add	#12,	r13	;#0x000c
 270:	7c 40 30 00 	mov.b	#48,	r12	;#0x0030
 274:	b0 12 6c 00 	call	#108		;#0x006c
 278:	48 43       	clr.b	r8		;
 27a:	49 43       	clr.b	r9		;
 27c:	37 40 5c 0b 	mov	#2908,	r7	;#0x0b5c
 280:	36 40 ea 0e 	mov	#3818,	r6	;#0x0eea
 284:	35 40 ec 0e 	mov	#3820,	r5	;#0x0eec

00000288 <.L42>:
 288:	7c 40 0c 00 	mov.b	#12,	r12	;#0x000c
 28c:	0c 51       	add	r1,	r12	;
 28e:	0c 58       	add	r8,	r12	;
 290:	6c 4c       	mov.b	@r12,	r12	;
 292:	87 12       	call	r7		;
 294:	0c 48       	mov	r8,	r12	;
 296:	7c f0 07 00 	and.b	#7,	r12	;
 29a:	3c 90 07 00 	cmp	#7,	r12	;
 29e:	0b 21       	jnz	$+536    	;abs 0x4b6
 2a0:	0c 46       	mov	r6,	r12	;

000002a2 <.L48>:
 2a2:	8a 12       	call	r10		;
 2a4:	18 53       	inc	r8		;
 2a6:	09 63       	adc	r9		;
 2a8:	38 90 70 00 	cmp	#112,	r8	;#0x0070
 2ac:	ed 23       	jnz	$-36     	;abs 0x288
 2ae:	09 93       	cmp	#0,	r9	;r3 As==00
 2b0:	eb 23       	jnz	$-40     	;abs 0x288
 2b2:	0c 41       	mov	r1,	r12	;
 2b4:	3c 50 4c 00 	add	#76,	r12	;#0x004c
 2b8:	b0 12 0a 05 	call	#1290		;#0x050a
 2bc:	39 40 f1 0e 	mov	#3825,	r9	;#0x0ef1
 2c0:	37 40 92 0b 	mov	#2962,	r7	;#0x0b92
 2c4:	38 40 78 0b 	mov	#2936,	r8	;#0x0b78

000002c8 <.L29>:
 2c8:	5e 43       	mov.b	#1,	r14	;r3 As==01
 2ca:	0d 41       	mov	r1,	r13	;
 2cc:	7c 40 30 00 	mov.b	#48,	r12	;#0x0030
 2d0:	b0 12 d2 00 	call	#210		;#0x00d2
 2d4:	f1 f0 7f 00 	and.b	#127,	0(r1)	;#0x007f
 2d8:	00 00 
 2da:	7e 40 29 00 	mov.b	#41,	r14	;#0x0029
 2de:	0d 41       	mov	r1,	r13	;
 2e0:	3d 50 0c 00 	add	#12,	r13	;#0x000c
 2e4:	7c 40 30 00 	mov.b	#48,	r12	;#0x0030
 2e8:	b0 12 6c 00 	call	#108		;#0x006c
 2ec:	3c 40 ee 0e 	mov	#3822,	r12	;#0x0eee
 2f0:	8a 12       	call	r10		;
 2f2:	0c 41       	mov	r1,	r12	;
 2f4:	3c 50 0c 00 	add	#12,	r12	;#0x000c
 2f8:	b0 12 08 06 	call	#1544		;#0x0608
 2fc:	b0 12 5c 0b 	call	#2908		;#0x0b5c
 300:	0c 49       	mov	r9,	r12	;
 302:	8a 12       	call	r10		;
 304:	0c 41       	mov	r1,	r12	;
 306:	3c 50 0c 00 	add	#12,	r12	;#0x000c
 30a:	b0 12 4c 09 	call	#2380		;#0x094c
 30e:	87 12       	call	r7		;
 310:	0c 49       	mov	r9,	r12	;
 312:	8a 12       	call	r10		;
 314:	0c 41       	mov	r1,	r12	;
 316:	3c 50 0c 00 	add	#12,	r12	;#0x000c
 31a:	b0 12 6e 08 	call	#2158		;#0x086e
 31e:	88 12       	call	r8		;
 320:	0c 49       	mov	r9,	r12	;
 322:	8a 12       	call	r10		;
 324:	0c 41       	mov	r1,	r12	;
 326:	3c 50 0c 00 	add	#12,	r12	;#0x000c
 32a:	b0 12 14 08 	call	#2068		;#0x0814
 32e:	88 12       	call	r8		;
 330:	5c 41 0e 00 	mov.b	14(r1),	r12	;0x0000e
 334:	7c f0 e3 ff 	and.b	#-29,	r12	;#0xffe3
 338:	4c 4c       	mov.b	r12,	r12	;
 33a:	0d 43       	clr	r13		;
 33c:	0c 5c       	rla	r12		;
 33e:	0c 5c       	rla	r12		;
 340:	0c 5c       	rla	r12		;
 342:	0c 5c       	rla	r12		;
 344:	0c 5c       	rla	r12		;
 346:	0c 5c       	rla	r12		;
 348:	0c 5c       	rla	r12		;
 34a:	0c 5c       	rla	r12		;
 34c:	5e 41 0d 00 	mov.b	13(r1),	r14	;0x0000d
 350:	0f 43       	clr	r15		;
 352:	06 4e       	mov	r14,	r6	;
 354:	06 5c       	add	r12,	r6	;
 356:	0c 49       	mov	r9,	r12	;
 358:	8a 12       	call	r10		;
 35a:	0c 46       	mov	r6,	r12	;
 35c:	88 12       	call	r8		;
 35e:	0c 41       	mov	r1,	r12	;
 360:	3c 50 0c 00 	add	#12,	r12	;#0x000c
 364:	b0 12 fc 06 	call	#1788		;#0x06fc
 368:	0f 41       	mov	r1,	r15	;
 36a:	1f 53       	inc	r15		;
 36c:	4e 43       	clr.b	r14		;
 36e:	b0 12 c0 0b 	call	#3008		;#0x0bc0
 372:	0c 49       	mov	r9,	r12	;
 374:	8a 12       	call	r10		;
 376:	0c 41       	mov	r1,	r12	;
 378:	3c 50 0c 00 	add	#12,	r12	;#0x000c
 37c:	b0 12 ec 06 	call	#1772		;#0x06ec
 380:	4c 93       	cmp.b	#0,	r12	;r3 As==00
 382:	9c 24       	jz	$+314    	;abs 0x4bc
 384:	3c 40 f3 0e 	mov	#3827,	r12	;#0x0ef3

00000388 <.L49>:
 388:	8a 12       	call	r10		;
 38a:	0c 41       	mov	r1,	r12	;
 38c:	1c 53       	inc	r12		;
 38e:	8a 12       	call	r10		;
 390:	0c 49       	mov	r9,	r12	;
 392:	8a 12       	call	r10		;
 394:	36 40 9e 07 	mov	#1950,	r6	;#0x079e
 398:	0d 41       	mov	r1,	r13	;
 39a:	3d 50 0c 00 	add	#12,	r13	;#0x000c
 39e:	7c 40 05 00 	mov.b	#5,	r12	;
 3a2:	86 12       	call	r6		;
 3a4:	04 4c       	mov	r12,	r4	;
 3a6:	35 40 c0 0b 	mov	#3008,	r5	;#0x0bc0
 3aa:	0f 41       	mov	r1,	r15	;
 3ac:	1f 53       	inc	r15		;
 3ae:	4e 43       	clr.b	r14		;
 3b0:	0d 43       	clr	r13		;
 3b2:	85 12       	call	r5		;
 3b4:	0c 41       	mov	r1,	r12	;
 3b6:	1c 53       	inc	r12		;
 3b8:	8a 12       	call	r10		;
 3ba:	0c 49       	mov	r9,	r12	;
 3bc:	8a 12       	call	r10		;
 3be:	0c 44       	mov	r4,	r12	;
 3c0:	88 12       	call	r8		;
 3c2:	0c 49       	mov	r9,	r12	;
 3c4:	8a 12       	call	r10		;
 3c6:	0d 41       	mov	r1,	r13	;
 3c8:	3d 50 0c 00 	add	#12,	r13	;#0x000c
 3cc:	7c 40 03 00 	mov.b	#3,	r12	;
 3d0:	86 12       	call	r6		;
 3d2:	04 4c       	mov	r12,	r4	;
 3d4:	0f 41       	mov	r1,	r15	;
 3d6:	1f 53       	inc	r15		;
 3d8:	4e 43       	clr.b	r14		;
 3da:	0d 43       	clr	r13		;
 3dc:	85 12       	call	r5		;
 3de:	0c 41       	mov	r1,	r12	;
 3e0:	1c 53       	inc	r12		;
 3e2:	8a 12       	call	r10		;
 3e4:	0c 49       	mov	r9,	r12	;
 3e6:	8a 12       	call	r10		;
 3e8:	0c 44       	mov	r4,	r12	;
 3ea:	88 12       	call	r8		;
 3ec:	0c 49       	mov	r9,	r12	;
 3ee:	8a 12       	call	r10		;
 3f0:	0d 41       	mov	r1,	r13	;
 3f2:	3d 50 0c 00 	add	#12,	r13	;#0x000c
 3f6:	7c 40 07 00 	mov.b	#7,	r12	;
 3fa:	86 12       	call	r6		;
 3fc:	0f 41       	mov	r1,	r15	;
 3fe:	1f 53       	inc	r15		;
 400:	4e 43       	clr.b	r14		;
 402:	0d 43       	clr	r13		;
 404:	85 12       	call	r5		;
 406:	0c 41       	mov	r1,	r12	;
 408:	1c 53       	inc	r12		;
 40a:	8a 12       	call	r10		;
 40c:	0c 49       	mov	r9,	r12	;
 40e:	8a 12       	call	r10		;
 410:	0d 41       	mov	r1,	r13	;
 412:	3d 50 0c 00 	add	#12,	r13	;#0x000c
 416:	7c 40 87 ff 	mov.b	#-121,	r12	;#0xff87
 41a:	86 12       	call	r6		;
 41c:	88 12       	call	r8		;
 41e:	0c 49       	mov	r9,	r12	;
 420:	8a 12       	call	r10		;
 422:	36 40 0c 06 	mov	#1548,	r6	;#0x060c
 426:	7d 40 1d 00 	mov.b	#29,	r13	;#0x001d
 42a:	0c 41       	mov	r1,	r12	;
 42c:	3c 50 0c 00 	add	#12,	r12	;#0x000c
 430:	86 12       	call	r6		;
 432:	87 12       	call	r7		;
 434:	0c 49       	mov	r9,	r12	;
 436:	8a 12       	call	r10		;
 438:	7d 40 21 00 	mov.b	#33,	r13	;#0x0021
 43c:	0c 41       	mov	r1,	r12	;
 43e:	3c 50 0c 00 	add	#12,	r12	;#0x000c
 442:	86 12       	call	r6		;
 444:	87 12       	call	r7		;
 446:	0c 49       	mov	r9,	r12	;
 448:	8a 12       	call	r10		;
 44a:	7d 40 25 00 	mov.b	#37,	r13	;#0x0025
 44e:	0c 41       	mov	r1,	r12	;
 450:	3c 50 0c 00 	add	#12,	r12	;#0x000c
 454:	86 12       	call	r6		;
 456:	87 12       	call	r7		;
 458:	82 43 b8 ff 	mov	#0,	&0xffb8	;r3 As==00
 45c:	b2 43 bc ff 	mov	#-1,	&0xffbc	;r3 As==11
 460:	b2 40 69 00 	mov	#105,	&0xffb8	;#0x0069
 464:	b8 ff 
 466:	3e 40 ba ff 	mov	#-70,	r14	;#0xffba
 46a:	3d 40 a2 ff 	mov	#-94,	r13	;#0xffa2
 46e:	4f 43       	clr.b	r15		;
 470:	76 40 05 00 	mov.b	#5,	r6	;
 474:	75 40 03 00 	mov.b	#3,	r5	;

00000478 <.L18>:
 478:	2c 4e       	mov	@r14,	r12	;
 47a:	34 40 00 20 	mov	#8192,	r4	;#0x2000
 47e:	04 9c       	cmp	r12,	r4	;
 480:	23 2b       	jnc	$-440    	;abs 0x2c8
 482:	2c 4d       	mov	@r13,	r12	;
 484:	0c 93       	cmp	#0,	r12	;r3 As==00
 486:	f8 37       	jge	$-14     	;abs 0x478
 488:	2c 4d       	mov	@r13,	r12	;
 48a:	7c f0 ff 00 	and.b	#255,	r12	;#0x00ff
 48e:	3c 90 43 00 	cmp	#67,	r12	;#0x0043
 492:	2e 24       	jz	$+94     	;abs 0x4f0
 494:	74 40 43 00 	mov.b	#67,	r4	;#0x0043
 498:	04 9c       	cmp	r12,	r4	;
 49a:	14 28       	jnc	$+42     	;abs 0x4c4
 49c:	3c 90 31 00 	cmp	#49,	r12	;#0x0031
 4a0:	2c 24       	jz	$+90     	;abs 0x4fa
 4a2:	3c 90 41 00 	cmp	#65,	r12	;#0x0041
 4a6:	2d 24       	jz	$+92     	;abs 0x502
 4a8:	3c 90 30 00 	cmp	#48,	r12	;#0x0030
 4ac:	e5 23       	jnz	$-52     	;abs 0x478
 4ae:	c1 45 00 00 	mov.b	r5,	0(r1)	;
 4b2:	30 40 78 04 	br	#0x0478		;

000004b6 <.L12>:
 4b6:	0c 45       	mov	r5,	r12	;
 4b8:	30 40 a2 02 	br	#0x02a2		;

000004bc <.L15>:
 4bc:	3c 40 f5 0e 	mov	#3829,	r12	;#0x0ef5
 4c0:	30 40 88 03 	br	#0x0388		;

000004c4 <.L20>:
 4c4:	3c 90 61 00 	cmp	#97,	r12	;#0x0061
 4c8:	1c 24       	jz	$+58     	;abs 0x502
 4ca:	74 40 61 00 	mov.b	#97,	r4	;#0x0061
 4ce:	04 9c       	cmp	r12,	r4	;
 4d0:	07 28       	jnc	$+16     	;abs 0x4e0
 4d2:	3c 90 52 00 	cmp	#82,	r12	;#0x0052
 4d6:	d0 23       	jnz	$-94     	;abs 0x478

000004d8 <.L26>:
 4d8:	30 40 00 f0 	br	#0xf000		;
 4dc:	30 40 78 04 	br	#0x0478		;

000004e0 <.L25>:
 4e0:	3c 90 63 00 	cmp	#99,	r12	;#0x0063
 4e4:	05 24       	jz	$+12     	;abs 0x4f0
 4e6:	3c 90 72 00 	cmp	#114,	r12	;#0x0072
 4ea:	f6 27       	jz	$-18     	;abs 0x4d8
 4ec:	30 40 78 04 	br	#0x0478		;

000004f0 <.L19>:
 4f0:	f1 d0 80 ff 	bis.b	#-128,	0(r1)	;#0xff80
 4f4:	00 00 
 4f6:	30 40 78 04 	br	#0x0478		;

000004fa <.L21>:
 4fa:	c1 46 00 00 	mov.b	r6,	0(r1)	;
 4fe:	30 40 78 04 	br	#0x0478		;

00000502 <.L22>:
 502:	c1 4f 00 00 	mov.b	r15,	0(r1)	;
 506:	30 40 78 04 	br	#0x0478		;

0000050a <bms_load_coef>:
 50a:	d2 4c 1a 00 	mov.b	26(r12),&0xc010	;0x0001a
 50e:	10 c0 
 510:	d2 4c 1b 00 	mov.b	27(r12),&0xc01e	;0x0001b
 514:	1e c0 
 516:	d2 4c 1c 00 	mov.b	28(r12),&0xc019	;0x0001c
 51a:	19 c0 
 51c:	d2 4c 1d 00 	mov.b	29(r12),&0xc01c	;0x0001d
 520:	1c c0 
 522:	d2 4c 1e 00 	mov.b	30(r12),&0xc012	;0x0001e
 526:	12 c0 
 528:	d2 4c 1f 00 	mov.b	31(r12),&0xc022	;0x0001f
 52c:	22 c0 
 52e:	d2 4c 20 00 	mov.b	32(r12),&0xc01d	;0x00020
 532:	1d c0 
 534:	d2 4c 21 00 	mov.b	33(r12),&0xc023	;0x00021
 538:	23 c0 
 53a:	d2 4c 22 00 	mov.b	34(r12),&0xc026	;0x00022
 53e:	26 c0 
 540:	d2 4c 23 00 	mov.b	35(r12),&0xc027	;0x00023
 544:	27 c0 
 546:	d2 4c 24 00 	mov.b	36(r12),&0xc025	;0x00024
 54a:	25 c0 
 54c:	d2 4c 25 00 	mov.b	37(r12),&0xc024	;0x00025
 550:	24 c0 
 552:	d2 4c 26 00 	mov.b	38(r12),&0xc011	;0x00026
 556:	11 c0 
 558:	d2 4c 27 00 	mov.b	39(r12),&0xc029	;0x00027
 55c:	29 c0 
 55e:	d2 4c 28 00 	mov.b	40(r12),&0xc018	;0x00028
 562:	18 c0 
 564:	5d 4c 0f 00 	mov.b	15(r12),r13	;0x0000f
 568:	0d 5d       	rla	r13		;
 56a:	0d 5d       	rla	r13		;
 56c:	0d 5d       	rla	r13		;
 56e:	0d 5d       	rla	r13		;
 570:	0d 5d       	rla	r13		;
 572:	0d 5d       	rla	r13		;
 574:	0d 5d       	rla	r13		;
 576:	0d 5d       	rla	r13		;
 578:	5e 4c 0e 00 	mov.b	14(r12),r14	;0x0000e
 57c:	0e 5d       	add	r13,	r14	;
 57e:	82 4e 14 c0 	mov	r14,	&0xc014	;
 582:	5d 4c 11 00 	mov.b	17(r12),r13	;0x00011
 586:	0d 5d       	rla	r13		;
 588:	0d 5d       	rla	r13		;
 58a:	0d 5d       	rla	r13		;
 58c:	0d 5d       	rla	r13		;
 58e:	0d 5d       	rla	r13		;
 590:	0d 5d       	rla	r13		;
 592:	0d 5d       	rla	r13		;
 594:	0d 5d       	rla	r13		;
 596:	5e 4c 10 00 	mov.b	16(r12),r14	;0x00010
 59a:	0e 5d       	add	r13,	r14	;
 59c:	82 4e 1a c0 	mov	r14,	&0xc01a	;
 5a0:	5d 4c 13 00 	mov.b	19(r12),r13	;0x00013
 5a4:	0d 5d       	rla	r13		;
 5a6:	0d 5d       	rla	r13		;
 5a8:	0d 5d       	rla	r13		;
 5aa:	0d 5d       	rla	r13		;
 5ac:	0d 5d       	rla	r13		;
 5ae:	0d 5d       	rla	r13		;
 5b0:	0d 5d       	rla	r13		;
 5b2:	0d 5d       	rla	r13		;
 5b4:	5e 4c 12 00 	mov.b	18(r12),r14	;0x00012
 5b8:	0e 5d       	add	r13,	r14	;
 5ba:	82 4e 20 c0 	mov	r14,	&0xc020	;
 5be:	5d 4c 15 00 	mov.b	21(r12),r13	;0x00015
 5c2:	0d 5d       	rla	r13		;
 5c4:	0d 5d       	rla	r13		;
 5c6:	0d 5d       	rla	r13		;
 5c8:	0d 5d       	rla	r13		;
 5ca:	0d 5d       	rla	r13		;
 5cc:	0d 5d       	rla	r13		;
 5ce:	0d 5d       	rla	r13		;
 5d0:	0d 5d       	rla	r13		;
 5d2:	5e 4c 14 00 	mov.b	20(r12),r14	;0x00014
 5d6:	0e 5d       	add	r13,	r14	;
 5d8:	82 4e 2a c0 	mov	r14,	&0xc02a	;
 5dc:	5d 4c 17 00 	mov.b	23(r12),r13	;0x00017
 5e0:	0d 5d       	rla	r13		;
 5e2:	0d 5d       	rla	r13		;
 5e4:	0d 5d       	rla	r13		;
 5e6:	0d 5d       	rla	r13		;
 5e8:	0d 5d       	rla	r13		;
 5ea:	0d 5d       	rla	r13		;
 5ec:	0d 5d       	rla	r13		;
 5ee:	0d 5d       	rla	r13		;
 5f0:	5e 4c 16 00 	mov.b	22(r12),r14	;0x00016
 5f4:	0e 5d       	add	r13,	r14	;
 5f6:	82 4e 16 c0 	mov	r14,	&0xc016	;
 5fa:	d2 4c 18 00 	mov.b	24(r12),&0xc013	;0x00018
 5fe:	13 c0 
 600:	d2 4c 19 00 	mov.b	25(r12),&0xc028	;0x00019
 604:	28 c0 
 606:	30 41       	ret			

00000608 <bms_get_ctrl_reg>:
 608:	6c 4c       	mov.b	@r12,	r12	;
 60a:	30 41       	ret			

0000060c <bms_get_minut_balancing>:
 60c:	0a 12       	push	r10		;
 60e:	09 12       	push	r9		;
 610:	08 12       	push	r8		;
 612:	07 12       	push	r7		;
 614:	06 12       	push	r6		;
 616:	7d 50 03 00 	add.b	#3,	r13	;
 61a:	3d f0 ff 00 	and	#255,	r13	;#0x00ff
 61e:	0c 5d       	add	r13,	r12	;
 620:	6e 4c       	mov.b	@r12,	r14	;
 622:	0f 43       	clr	r15		;
 624:	0d 4e       	mov	r14,	r13	;
 626:	0d 5e       	add	r14,	r13	;
 628:	0e 4f       	mov	r15,	r14	;
 62a:	0e 6f       	addc	r15,	r14	;
 62c:	0d 5d       	rla	r13		;
 62e:	0e 6e       	rlc	r14		;
 630:	0d 5d       	rla	r13		;
 632:	0e 6e       	rlc	r14		;
 634:	0d 5d       	rla	r13		;
 636:	0e 6e       	rlc	r14		;
 638:	0d 5d       	rla	r13		;
 63a:	0e 6e       	rlc	r14		;
 63c:	0d 5d       	rla	r13		;
 63e:	0e 6e       	rlc	r14		;
 640:	0d 5d       	rla	r13		;
 642:	0e 6e       	rlc	r14		;
 644:	0d 5d       	rla	r13		;
 646:	07 4e       	mov	r14,	r7	;
 648:	07 6e       	addc	r14,	r7	;
 64a:	0e 4d       	mov	r13,	r14	;
 64c:	5d 4c ff ff 	mov.b	-1(r12),r13	;
 650:	0d de       	bis	r14,	r13	;
 652:	0d 5d       	rla	r13		;
 654:	0e 47       	mov	r7,	r14	;
 656:	0e 67       	addc	r7,	r14	;
 658:	0d 5d       	rla	r13		;
 65a:	0e 6e       	rlc	r14		;
 65c:	0d 5d       	rla	r13		;
 65e:	0e 6e       	rlc	r14		;
 660:	0d 5d       	rla	r13		;
 662:	0e 6e       	rlc	r14		;
 664:	0d 5d       	rla	r13		;
 666:	0e 6e       	rlc	r14		;
 668:	0d 5d       	rla	r13		;
 66a:	0e 6e       	rlc	r14		;
 66c:	0d 5d       	rla	r13		;
 66e:	0e 6e       	rlc	r14		;
 670:	0d 5d       	rla	r13		;
 672:	0e 6e       	rlc	r14		;
 674:	07 4e       	mov	r14,	r7	;
 676:	5e 4c fe ff 	mov.b	-2(r12),r14	;
 67a:	0e dd       	bis	r13,	r14	;
 67c:	0e 5e       	rla	r14		;
 67e:	0d 47       	mov	r7,	r13	;
 680:	0d 67       	addc	r7,	r13	;
 682:	0e 5e       	rla	r14		;
 684:	0d 6d       	rlc	r13		;
 686:	0e 5e       	rla	r14		;
 688:	0d 6d       	rlc	r13		;
 68a:	0e 5e       	rla	r14		;
 68c:	0d 6d       	rlc	r13		;
 68e:	0e 5e       	rla	r14		;
 690:	0d 6d       	rlc	r13		;
 692:	0e 5e       	rla	r14		;
 694:	0d 6d       	rlc	r13		;
 696:	0e 5e       	rla	r14		;
 698:	0d 6d       	rlc	r13		;
 69a:	0e 5e       	rla	r14		;
 69c:	0d 6d       	rlc	r13		;
 69e:	56 4c fd ff 	mov.b	-3(r12),r6	;
 6a2:	06 de       	bis	r14,	r6	;
 6a4:	07 4d       	mov	r13,	r7	;
 6a6:	0c 46       	mov	r6,	r12	;
 6a8:	0c 56       	add	r6,	r12	;
 6aa:	0d 6d       	rlc	r13		;
 6ac:	0c 5c       	rla	r12		;
 6ae:	0d 6d       	rlc	r13		;
 6b0:	08 4c       	mov	r12,	r8	;
 6b2:	08 5c       	add	r12,	r8	;
 6b4:	09 4d       	mov	r13,	r9	;
 6b6:	09 6d       	addc	r13,	r9	;
 6b8:	08 86       	sub	r6,	r8	;
 6ba:	09 77       	subc	r7,	r9	;
 6bc:	0c 48       	mov	r8,	r12	;
 6be:	0c 58       	add	r8,	r12	;
 6c0:	0d 49       	mov	r9,	r13	;
 6c2:	0d 69       	addc	r9,	r13	;
 6c4:	0a 4c       	mov	r12,	r10	;
 6c6:	0a 5c       	add	r12,	r10	;
 6c8:	0b 4d       	mov	r13,	r11	;
 6ca:	0b 6d       	addc	r13,	r11	;
 6cc:	0a 86       	sub	r6,	r10	;
 6ce:	0b 77       	subc	r7,	r11	;
 6d0:	0c 4a       	mov	r10,	r12	;
 6d2:	0c 5a       	add	r10,	r12	;
 6d4:	0d 4b       	mov	r11,	r13	;
 6d6:	0d 6b       	addc	r11,	r13	;
 6d8:	0c 5c       	rla	r12		;
 6da:	0d 6d       	rlc	r13		;
 6dc:	0c 56       	add	r6,	r12	;
 6de:	0d 67       	addc	r7,	r13	;
 6e0:	7e 40 09 00 	mov.b	#9,	r14	;
 6e4:	b0 12 ea 0d 	call	#3562		;#0x0dea
 6e8:	30 40 b6 0d 	br	#0x0db6		;

000006ec <bms_get_current_flow>:
 6ec:	5c 4c 02 00 	mov.b	2(r12),	r12	;
 6f0:	7d 40 05 00 	mov.b	#5,	r13	;
 6f4:	b0 12 d0 0d 	call	#3536		;#0x0dd0
 6f8:	5c f3       	and.b	#1,	r12	;r3 As==01
 6fa:	30 41       	ret			

000006fc <bms_get_current>:
 6fc:	0a 12       	push	r10		;
 6fe:	5b 4c 02 00 	mov.b	2(r12),	r11	;
 702:	4e 4b       	mov.b	r11,	r14	;
 704:	7e f0 e3 ff 	and.b	#-29,	r14	;#0xffe3
 708:	4e 4e       	mov.b	r14,	r14	;
 70a:	0f 43       	clr	r15		;
 70c:	0d 4e       	mov	r14,	r13	;
 70e:	0d 5e       	add	r14,	r13	;
 710:	0d 5d       	rla	r13		;
 712:	0d 5d       	rla	r13		;
 714:	0d 5d       	rla	r13		;
 716:	0d 5d       	rla	r13		;
 718:	0d 5d       	rla	r13		;
 71a:	0d 5d       	rla	r13		;
 71c:	0d 5d       	rla	r13		;
 71e:	5e 4c 01 00 	mov.b	1(r12),	r14	;
 722:	0e 5d       	add	r13,	r14	;
 724:	0c 4e       	mov	r14,	r12	;
 726:	3c f0 ff 03 	and	#1023,	r12	;#0x03ff
 72a:	4d 43       	clr.b	r13		;
 72c:	7b f0 e0 ff 	and.b	#-32,	r11	;#0xffe0
 730:	4e 4b       	mov.b	r11,	r14	;
 732:	7b 90 40 00 	cmp.b	#64,	r11	;#0x0040
 736:	1d 24       	jz	$+60     	;abs 0x772
 738:	7a 40 40 00 	mov.b	#64,	r10	;#0x0040
 73c:	4a 9b       	cmp.b	r11,	r10	;
 73e:	07 28       	jnc	$+16     	;abs 0x74e
 740:	0e 9d       	cmp	r13,	r14	;
 742:	25 24       	jz	$+76     	;abs 0x78e
 744:	7b 90 20 00 	cmp.b	#32,	r11	;#0x0020
 748:	0c 24       	jz	$+26     	;abs 0x762

0000074a <.L8>:
 74a:	3a 41       	pop	r10		;
 74c:	30 41       	ret			

0000074e <.L10>:
 74e:	7b 90 80 ff 	cmp.b	#-128,	r11	;#0xff80
 752:	21 24       	jz	$+68     	;abs 0x796
 754:	7b 90 c0 ff 	cmp.b	#-64,	r11	;#0xffc0
 758:	f8 23       	jnz	$-14     	;abs 0x74a
 75a:	1a 42 20 c0 	mov	&0xc020,r10	;0xc020
 75e:	30 40 66 07 	br	#0x0766		;

00000762 <.L12>:
 762:	1a 42 16 c0 	mov	&0xc016,r10	;0xc016

00000766 <.L16>:
 766:	0e 4a       	mov	r10,	r14	;
 768:	0f 43       	clr	r15		;
 76a:	b0 12 f0 0d 	call	#3568		;#0x0df0
 76e:	30 40 4a 07 	br	#0x074a		;

00000772 <.L9>:
 772:	0e 4c       	mov	r12,	r14	;
 774:	0f 4d       	mov	r13,	r15	;
 776:	1a 42 14 c0 	mov	&0xc014,r10	;0xc014
 77a:	0c 4a       	mov	r10,	r12	;
 77c:	0d 43       	clr	r13		;
 77e:	b0 12 f0 0d 	call	#3568		;#0x0df0
 782:	0d 11       	rra	r13		;
 784:	0c 10       	rrc	r12		;
 786:	0d 11       	rra	r13		;
 788:	0c 10       	rrc	r12		;
 78a:	30 40 4a 07 	br	#0x074a		;

0000078e <.L11>:
 78e:	1a 42 1a c0 	mov	&0xc01a,r10	;0xc01a
 792:	30 40 66 07 	br	#0x0766		;

00000796 <.L14>:
 796:	1a 42 2a c0 	mov	&0xc02a,r10	;0xc02a
 79a:	30 40 66 07 	br	#0x0766		;

0000079e <bms_get_voltage>:
 79e:	4e 4c       	mov.b	r12,	r14	;
 7a0:	0c 4e       	mov	r14,	r12	;
 7a2:	7c f0 7f 00 	and.b	#127,	r12	;#0x007f
 7a6:	0d 5c       	add	r12,	r13	;
 7a8:	5c 4d 01 00 	mov.b	1(r13),	r12	;
 7ac:	0c 5c       	rla	r12		;
 7ae:	0c 5c       	rla	r12		;
 7b0:	0c 5c       	rla	r12		;
 7b2:	0c 5c       	rla	r12		;
 7b4:	0c 5c       	rla	r12		;
 7b6:	0c 5c       	rla	r12		;
 7b8:	0c 5c       	rla	r12		;
 7ba:	0c 5c       	rla	r12		;
 7bc:	6d 4d       	mov.b	@r13,	r13	;
 7be:	0c 5d       	add	r13,	r12	;
 7c0:	7e 90 05 00 	cmp.b	#5,	r14	;
 7c4:	23 24       	jz	$+72     	;abs 0x80c
 7c6:	7f 40 05 00 	mov.b	#5,	r15	;
 7ca:	4f 9e       	cmp.b	r14,	r15	;
 7cc:	06 28       	jnc	$+14     	;abs 0x7da
 7ce:	7e 90 03 00 	cmp.b	#3,	r14	;
 7d2:	1c 24       	jz	$+58     	;abs 0x80c

000007d4 <.L33>:
 7d4:	3c 43       	mov	#-1,	r12	;r3 As==11
 7d6:	30 40 e6 07 	br	#0x07e6		;

000007da <.L19>:
 7da:	7e 90 07 00 	cmp.b	#7,	r14	;
 7de:	04 24       	jz	$+10     	;abs 0x7e8
 7e0:	7e 90 87 ff 	cmp.b	#-121,	r14	;#0xff87
 7e4:	f7 23       	jnz	$-16     	;abs 0x7d4

000007e6 <.L17>:
 7e6:	30 41       	ret			

000007e8 <.L21>:
 7e8:	3d 40 ff 01 	mov	#511,	r13	;#0x01ff
 7ec:	0d 9c       	cmp	r12,	r13	;
 7ee:	09 2c       	jc	$+20     	;abs 0x802
 7f0:	0d 4c       	mov	r12,	r13	;
 7f2:	3d 50 00 fe 	add	#-512,	r13	;#0xfe00

000007f6 <.L23>:
 7f6:	5c 42 28 c0 	mov.b	&0xc028,r12	;0xc028

000007fa <.L34>:
 7fa:	b0 12 42 0e 	call	#3650		;#0x0e42
 7fe:	30 40 e6 07 	br	#0x07e6		;

00000802 <.L22>:
 802:	3d 40 00 02 	mov	#512,	r13	;#0x0200
 806:	0d 8c       	sub	r12,	r13	;
 808:	30 40 f6 07 	br	#0x07f6		;

0000080c <.L18>:
 80c:	5d 42 13 c0 	mov.b	&0xc013,r13	;0xc013
 810:	30 40 fa 07 	br	#0x07fa		;

00000814 <bms_get_total_charge>:
 814:	0a 12       	push	r10		;
 816:	09 12       	push	r9		;
 818:	09 4c       	mov	r12,	r9	;
 81a:	5a 4c 1b 00 	mov.b	27(r12),r10	;0x0001b
 81e:	0a 5a       	rla	r10		;
 820:	0a 5a       	rla	r10		;
 822:	0a 5a       	rla	r10		;
 824:	0a 5a       	rla	r10		;
 826:	0a 5a       	rla	r10		;
 828:	0a 5a       	rla	r10		;
 82a:	0a 5a       	rla	r10		;
 82c:	0a 5a       	rla	r10		;
 82e:	5c 4c 17 00 	mov.b	23(r12),r12	;0x00017
 832:	0c 5c       	rla	r12		;
 834:	0c 5c       	rla	r12		;
 836:	0c 5c       	rla	r12		;
 838:	0c 5c       	rla	r12		;
 83a:	0c 5c       	rla	r12		;
 83c:	0c 5c       	rla	r12		;
 83e:	0c 5c       	rla	r12		;
 840:	0c 5c       	rla	r12		;
 842:	5d 49 16 00 	mov.b	22(r9),	r13	;0x00016
 846:	0c 5d       	add	r13,	r12	;
 848:	5d 42 11 c0 	mov.b	&0xc011,r13	;0xc011
 84c:	b0 12 dc 0d 	call	#3548		;#0x0ddc
 850:	0d 4c       	mov	r12,	r13	;
 852:	5c 42 29 c0 	mov.b	&0xc029,r12	;0xc029
 856:	b0 12 42 0e 	call	#3650		;#0x0e42
 85a:	5d 42 18 c0 	mov.b	&0xc018,r13	;0xc018
 85e:	b0 12 dc 0d 	call	#3548		;#0x0ddc
 862:	59 49 1a 00 	mov.b	26(r9),	r9	;0x0001a
 866:	0a 59       	add	r9,	r10	;
 868:	0c 5a       	add	r10,	r12	;
 86a:	30 40 bc 0d 	br	#0x0dbc		;

0000086e <bms_get_total_discharge>:
 86e:	0a 12       	push	r10		;
 870:	09 12       	push	r9		;
 872:	08 12       	push	r8		;
 874:	07 12       	push	r7		;
 876:	06 12       	push	r6		;
 878:	05 12       	push	r5		;
 87a:	06 4c       	mov	r12,	r6	;
 87c:	5c 4c 0e 00 	mov.b	14(r12),r12	;0x0000e
 880:	5d 42 10 c0 	mov.b	&0xc010,r13	;0xc010
 884:	b0 12 dc 0d 	call	#3548		;#0x0ddc
 888:	07 4c       	mov	r12,	r7	;
 88a:	5c 46 10 00 	mov.b	16(r6),	r12	;0x00010
 88e:	5d 42 1c c0 	mov.b	&0xc01c,r13	;0xc01c
 892:	b0 12 dc 0d 	call	#3548		;#0x0ddc
 896:	08 4c       	mov	r12,	r8	;
 898:	5c 46 12 00 	mov.b	18(r6),	r12	;0x00012
 89c:	0c 5c       	rla	r12		;
 89e:	0c 5c       	rla	r12		;
 8a0:	0c 5c       	rla	r12		;
 8a2:	0c 5c       	rla	r12		;
 8a4:	0c 5c       	rla	r12		;
 8a6:	0c 5c       	rla	r12		;
 8a8:	0c 5c       	rla	r12		;
 8aa:	0c 5c       	rla	r12		;
 8ac:	5d 46 11 00 	mov.b	17(r6),	r13	;0x00011
 8b0:	0c 5d       	add	r13,	r12	;
 8b2:	5d 42 1d c0 	mov.b	&0xc01d,r13	;0xc01d
 8b6:	b0 12 dc 0d 	call	#3548		;#0x0ddc
 8ba:	09 4c       	mov	r12,	r9	;
 8bc:	5c 46 14 00 	mov.b	20(r6),	r12	;0x00014
 8c0:	0c 5c       	rla	r12		;
 8c2:	0c 5c       	rla	r12		;
 8c4:	0c 5c       	rla	r12		;
 8c6:	0c 5c       	rla	r12		;
 8c8:	0c 5c       	rla	r12		;
 8ca:	0c 5c       	rla	r12		;
 8cc:	0c 5c       	rla	r12		;
 8ce:	0c 5c       	rla	r12		;
 8d0:	5d 46 13 00 	mov.b	19(r6),	r13	;0x00013
 8d4:	0c 5d       	add	r13,	r12	;
 8d6:	5d 42 27 c0 	mov.b	&0xc027,r13	;0xc027
 8da:	b0 12 dc 0d 	call	#3548		;#0x0ddc
 8de:	0a 4c       	mov	r12,	r10	;
 8e0:	5c 46 19 00 	mov.b	25(r6),	r12	;0x00019
 8e4:	0c 5c       	rla	r12		;
 8e6:	0c 5c       	rla	r12		;
 8e8:	0c 5c       	rla	r12		;
 8ea:	0c 5c       	rla	r12		;
 8ec:	0c 5c       	rla	r12		;
 8ee:	0c 5c       	rla	r12		;
 8f0:	0c 5c       	rla	r12		;
 8f2:	0c 5c       	rla	r12		;
 8f4:	55 46 18 00 	mov.b	24(r6),	r5	;0x00018
 8f8:	05 5c       	add	r12,	r5	;
 8fa:	36 40 42 0e 	mov	#3650,	r6	;#0x0e42
 8fe:	0d 47       	mov	r7,	r13	;
 900:	5c 42 1e c0 	mov.b	&0xc01e,r12	;0xc01e
 904:	86 12       	call	r6		;
 906:	5d 42 19 c0 	mov.b	&0xc019,r13	;0xc019
 90a:	b0 12 dc 0d 	call	#3548		;#0x0ddc
 90e:	05 5c       	add	r12,	r5	;
 910:	0d 48       	mov	r8,	r13	;
 912:	5c 42 12 c0 	mov.b	&0xc012,r12	;0xc012
 916:	86 12       	call	r6		;
 918:	5d 42 22 c0 	mov.b	&0xc022,r13	;0xc022
 91c:	b0 12 dc 0d 	call	#3548		;#0x0ddc
 920:	08 45       	mov	r5,	r8	;
 922:	08 5c       	add	r12,	r8	;
 924:	0d 49       	mov	r9,	r13	;
 926:	5c 42 23 c0 	mov.b	&0xc023,r12	;0xc023
 92a:	86 12       	call	r6		;
 92c:	5d 42 26 c0 	mov.b	&0xc026,r13	;0xc026
 930:	b0 12 dc 0d 	call	#3548		;#0x0ddc
 934:	08 5c       	add	r12,	r8	;
 936:	0d 4a       	mov	r10,	r13	;
 938:	5c 42 25 c0 	mov.b	&0xc025,r12	;0xc025
 93c:	86 12       	call	r6		;
 93e:	5d 42 24 c0 	mov.b	&0xc024,r13	;0xc024
 942:	b0 12 dc 0d 	call	#3548		;#0x0ddc
 946:	0c 58       	add	r8,	r12	;
 948:	30 40 b4 0d 	br	#0x0db4		;

0000094c <bms_get_elapsed_time>:
 94c:	0a 12       	push	r10		;
 94e:	5e 4c 0c 00 	mov.b	12(r12),r14	;0x0000c
 952:	0f 43       	clr	r15		;
 954:	0e 5e       	rla	r14		;
 956:	0d 4f       	mov	r15,	r13	;
 958:	0d 6f       	addc	r15,	r13	;
 95a:	0e 5e       	rla	r14		;
 95c:	0d 6d       	rlc	r13		;
 95e:	0e 5e       	rla	r14		;
 960:	0d 6d       	rlc	r13		;
 962:	0e 5e       	rla	r14		;
 964:	0d 6d       	rlc	r13		;
 966:	0e 5e       	rla	r14		;
 968:	0d 6d       	rlc	r13		;
 96a:	0e 5e       	rla	r14		;
 96c:	0d 6d       	rlc	r13		;
 96e:	0e 5e       	rla	r14		;
 970:	0d 6d       	rlc	r13		;
 972:	0e 5e       	rla	r14		;
 974:	0d 6d       	rlc	r13		;
 976:	5a 4c 0b 00 	mov.b	11(r12),r10	;0x0000b
 97a:	0b 43       	clr	r11		;
 97c:	0e 5a       	add	r10,	r14	;
 97e:	0d 6b       	addc	r11,	r13	;
 980:	0e 5e       	rla	r14		;
 982:	0d 6d       	rlc	r13		;
 984:	0e 5e       	rla	r14		;
 986:	0d 6d       	rlc	r13		;
 988:	0e 5e       	rla	r14		;
 98a:	0d 6d       	rlc	r13		;
 98c:	0e 5e       	rla	r14		;
 98e:	0d 6d       	rlc	r13		;
 990:	0e 5e       	rla	r14		;
 992:	0d 6d       	rlc	r13		;
 994:	0e 5e       	rla	r14		;
 996:	0d 6d       	rlc	r13		;
 998:	0e 5e       	rla	r14		;
 99a:	0d 6d       	rlc	r13		;
 99c:	0e 5e       	rla	r14		;
 99e:	0d 6d       	rlc	r13		;
 9a0:	5a 4c 0a 00 	mov.b	10(r12),r10	;0x0000a
 9a4:	0b 43       	clr	r11		;
 9a6:	0e 5a       	add	r10,	r14	;
 9a8:	0d 6b       	addc	r11,	r13	;
 9aa:	0e 5e       	rla	r14		;
 9ac:	0d 6d       	rlc	r13		;
 9ae:	0e 5e       	rla	r14		;
 9b0:	0d 6d       	rlc	r13		;
 9b2:	0e 5e       	rla	r14		;
 9b4:	0d 6d       	rlc	r13		;
 9b6:	0e 5e       	rla	r14		;
 9b8:	0d 6d       	rlc	r13		;
 9ba:	0e 5e       	rla	r14		;
 9bc:	0d 6d       	rlc	r13		;
 9be:	0e 5e       	rla	r14		;
 9c0:	0d 6d       	rlc	r13		;
 9c2:	0e 5e       	rla	r14		;
 9c4:	0d 6d       	rlc	r13		;
 9c6:	0e 5e       	rla	r14		;
 9c8:	0d 6d       	rlc	r13		;
 9ca:	5a 4c 09 00 	mov.b	9(r12),	r10	;
 9ce:	0b 43       	clr	r11		;
 9d0:	0c 4a       	mov	r10,	r12	;
 9d2:	0c 5e       	add	r14,	r12	;
 9d4:	0d 6b       	addc	r11,	r13	;
 9d6:	3a 41       	pop	r10		;
 9d8:	30 41       	ret			

000009da <neo430_twi_enable>:
 9da:	3c f0 ff 00 	and	#255,	r12	;#0x00ff
 9de:	3d 40 e8 ff 	mov	#-24,	r13	;#0xffe8
 9e2:	8d 43 00 00 	mov	#0,	0(r13)	;r3 As==00
 9e6:	0c 5c       	rla	r12		;
 9e8:	0c 5c       	rla	r12		;
 9ea:	0c 5c       	rla	r12		;
 9ec:	0c 5c       	rla	r12		;
 9ee:	1c d3       	bis	#1,	r12	;r3 As==01
 9f0:	8d 4c 00 00 	mov	r12,	0(r13)	;
 9f4:	30 41       	ret			

000009f6 <neo430_twi_mack_enable>:
 9f6:	b2 d0 00 01 	bis	#256,	&0xffe8	;#0x0100
 9fa:	e8 ff 
 9fc:	30 41       	ret			

000009fe <neo430_twi_mack_disable>:
 9fe:	b2 f0 ff fe 	and	#-257,	&0xffe8	;#0xfeff
 a02:	e8 ff 
 a04:	30 41       	ret			

00000a06 <neo430_twi_trans>:
 a06:	3c f0 ff 00 	and	#255,	r12	;#0x00ff
 a0a:	82 4c ea ff 	mov	r12,	&0xffea	;
 a0e:	3c 40 e8 ff 	mov	#-24,	r12	;#0xffe8

00000a12 <.L6>:
 a12:	bc b2 00 00 	bit	#8,	0(r12)	;r2 As==11
 a16:	fd 23       	jnz	$-4      	;abs 0xa12
 a18:	1c 42 ea ff 	mov	&0xffea,r12	;0xffea
 a1c:	3c e3       	inv	r12		;
 a1e:	7d 40 0f 00 	mov.b	#15,	r13	;#0x000f
 a22:	b0 12 dc 0d 	call	#3548		;#0x0ddc
 a26:	30 41       	ret			

00000a28 <neo430_twi_get_data>:
 a28:	1c 42 ea ff 	mov	&0xffea,r12	;0xffea
 a2c:	30 41       	ret			

00000a2e <neo430_twi_generate_stop>:
 a2e:	3c 40 e8 ff 	mov	#-24,	r12	;#0xffe8
 a32:	ac d2 00 00 	bis	#4,	0(r12)	;r2 As==10

00000a36 <.L10>:
 a36:	bc b2 00 00 	bit	#8,	0(r12)	;r2 As==11
 a3a:	fd 23       	jnz	$-4      	;abs 0xa36
 a3c:	30 41       	ret			

00000a3e <neo430_twi_generate_start>:
 a3e:	3c 40 e8 ff 	mov	#-24,	r12	;#0xffe8
 a42:	ac d3 00 00 	bis	#2,	0(r12)	;r3 As==10

00000a46 <.L13>:
 a46:	bc b2 00 00 	bit	#8,	0(r12)	;r2 As==11
 a4a:	fd 23       	jnz	$-4      	;abs 0xa46
 a4c:	30 41       	ret			

00000a4e <neo430_twi_start_trans>:
 a4e:	0a 12       	push	r10		;
 a50:	4a 4c       	mov.b	r12,	r10	;
 a52:	b0 12 3e 0a 	call	#2622		;#0x0a3e
 a56:	82 4a ea ff 	mov	r10,	&0xffea	;
 a5a:	3c 40 e8 ff 	mov	#-24,	r12	;#0xffe8

00000a5e <.L16>:
 a5e:	bc b2 00 00 	bit	#8,	0(r12)	;r2 As==11
 a62:	fd 23       	jnz	$-4      	;abs 0xa5e
 a64:	1c 42 ea ff 	mov	&0xffea,r12	;0xffea
 a68:	3c e3       	inv	r12		;
 a6a:	7d 40 0f 00 	mov.b	#15,	r13	;#0x000f
 a6e:	b0 12 dc 0d 	call	#3548		;#0x0ddc
 a72:	3a 41       	pop	r10		;
 a74:	30 41       	ret			

00000a76 <neo430_uart_setup>:
 a76:	0a 12       	push	r10		;
 a78:	09 12       	push	r9		;
 a7a:	1a 42 fc ff 	mov	&0xfffc,r10	;0xfffc
 a7e:	1b 42 fe ff 	mov	&0xfffe,r11	;0xfffe
 a82:	0e 4c       	mov	r12,	r14	;
 a84:	0e 5c       	add	r12,	r14	;
 a86:	0f 4d       	mov	r13,	r15	;
 a88:	0f 6d       	addc	r13,	r15	;
 a8a:	4c 43       	clr.b	r12		;
 a8c:	09 4f       	mov	r15,	r9	;

00000a8e <.L2>:
 a8e:	0b 9f       	cmp	r15,	r11	;
 a90:	04 28       	jnc	$+10     	;abs 0xa9a
 a92:	09 9b       	cmp	r11,	r9	;
 a94:	1b 20       	jnz	$+56     	;abs 0xacc
 a96:	0a 9e       	cmp	r14,	r10	;
 a98:	19 2c       	jc	$+52     	;abs 0xacc

00000a9a <.L10>:
 a9a:	4a 43       	clr.b	r10		;
 a9c:	79 40 03 00 	mov.b	#3,	r9	;

00000aa0 <.L5>:
 aa0:	7d 40 ff 00 	mov.b	#255,	r13	;#0x00ff
 aa4:	0d 9c       	cmp	r12,	r13	;
 aa6:	17 28       	jnc	$+48     	;abs 0xad6
 aa8:	82 43 a0 ff 	mov	#0,	&0xffa0	;r3 As==00
 aac:	0d 4a       	mov	r10,	r13	;
 aae:	0d 5a       	add	r10,	r13	;
 ab0:	0d 5d       	rla	r13		;
 ab2:	0d 5d       	rla	r13		;
 ab4:	0d 5d       	rla	r13		;
 ab6:	0d 5d       	rla	r13		;
 ab8:	0d 5d       	rla	r13		;
 aba:	0d 5d       	rla	r13		;
 abc:	0d 5d       	rla	r13		;
 abe:	0d dc       	bis	r12,	r13	;
 ac0:	3d d0 00 10 	bis	#4096,	r13	;#0x1000
 ac4:	82 4d a0 ff 	mov	r13,	&0xffa0	;
 ac8:	30 40 bc 0d 	br	#0x0dbc		;

00000acc <.L3>:
 acc:	0a 8e       	sub	r14,	r10	;
 ace:	0b 7f       	subc	r15,	r11	;
 ad0:	1c 53       	inc	r12		;
 ad2:	30 40 8e 0a 	br	#0x0a8e		;

00000ad6 <.L9>:
 ad6:	6a 93       	cmp.b	#2,	r10	;r3 As==10
 ad8:	02 24       	jz	$+6      	;abs 0xade
 ada:	6a 92       	cmp.b	#4,	r10	;r2 As==10
 adc:	08 20       	jnz	$+18     	;abs 0xaee

00000ade <.L6>:
 ade:	0d 49       	mov	r9,	r13	;
 ae0:	b0 12 dc 0d 	call	#3548		;#0x0ddc

00000ae4 <.L8>:
 ae4:	5a 53       	inc.b	r10		;
 ae6:	3a f0 ff 00 	and	#255,	r10	;#0x00ff
 aea:	30 40 a0 0a 	br	#0x0aa0		;

00000aee <.L7>:
 aee:	12 c3       	clrc			
 af0:	0c 10       	rrc	r12		;
 af2:	30 40 e4 0a 	br	#0x0ae4		;

00000af6 <neo430_uart_putc>:
 af6:	3c f0 ff 00 	and	#255,	r12	;#0x00ff
 afa:	3e 40 a0 ff 	mov	#-96,	r14	;#0xffa0

00000afe <.L17>:
 afe:	2d 4e       	mov	@r14,	r13	;
 b00:	0d 93       	cmp	#0,	r13	;r3 As==00
 b02:	fd 3b       	jl	$-4      	;abs 0xafe
 b04:	82 4c a2 ff 	mov	r12,	&0xffa2	;
 b08:	30 41       	ret			

00000b0a <neo430_uart_br_print>:
 b0a:	0a 12       	push	r10		;
 b0c:	09 12       	push	r9		;
 b0e:	08 12       	push	r8		;
 b10:	07 12       	push	r7		;
 b12:	09 4c       	mov	r12,	r9	;
 b14:	38 40 f6 0a 	mov	#2806,	r8	;#0x0af6
 b18:	77 40 0d 00 	mov.b	#13,	r7	;#0x000d

00000b1c <.L28>:
 b1c:	6a 49       	mov.b	@r9,	r10	;
 b1e:	0a 93       	cmp	#0,	r10	;r3 As==00
 b20:	02 20       	jnz	$+6      	;abs 0xb26
 b22:	30 40 b8 0d 	br	#0x0db8		;

00000b26 <.L30>:
 b26:	3a 90 0a 00 	cmp	#10,	r10	;#0x000a
 b2a:	02 20       	jnz	$+6      	;abs 0xb30
 b2c:	4c 47       	mov.b	r7,	r12	;
 b2e:	88 12       	call	r8		;

00000b30 <.L29>:
 b30:	4c 4a       	mov.b	r10,	r12	;
 b32:	88 12       	call	r8		;
 b34:	19 53       	inc	r9		;
 b36:	30 40 1c 0b 	br	#0x0b1c		;

00000b3a <neo430_uart_print_hex_char>:
 b3a:	7c f0 0f 00 	and.b	#15,	r12	;#0x000f
 b3e:	7d 40 09 00 	mov.b	#9,	r13	;
 b42:	4d 9c       	cmp.b	r12,	r13	;
 b44:	05 28       	jnc	$+12     	;abs 0xb50
 b46:	3c 50 30 00 	add	#48,	r12	;#0x0030

00000b4a <.L49>:
 b4a:	b0 12 f6 0a 	call	#2806		;#0x0af6
 b4e:	30 41       	ret			

00000b50 <.L48>:
 b50:	7c 50 57 00 	add.b	#87,	r12	;#0x0057
 b54:	3c f0 ff 00 	and	#255,	r12	;#0x00ff
 b58:	30 40 4a 0b 	br	#0x0b4a		;

00000b5c <neo430_uart_print_hex_byte>:
 b5c:	0a 12       	push	r10		;
 b5e:	09 12       	push	r9		;
 b60:	49 4c       	mov.b	r12,	r9	;
 b62:	0c 49       	mov	r9,	r12	;
 b64:	6d 42       	mov.b	#4,	r13	;r2 As==10
 b66:	b0 12 dc 0d 	call	#3548		;#0x0ddc
 b6a:	3a 40 3a 0b 	mov	#2874,	r10	;#0x0b3a
 b6e:	8a 12       	call	r10		;
 b70:	4c 49       	mov.b	r9,	r12	;
 b72:	8a 12       	call	r10		;
 b74:	30 40 bc 0d 	br	#0x0dbc		;

00000b78 <neo430_uart_print_hex_word>:
 b78:	0a 12       	push	r10		;
 b7a:	09 12       	push	r9		;
 b7c:	09 4c       	mov	r12,	r9	;
 b7e:	7d 42       	mov.b	#8,	r13	;r2 As==11
 b80:	b0 12 dc 0d 	call	#3548		;#0x0ddc
 b84:	3a 40 5c 0b 	mov	#2908,	r10	;#0x0b5c
 b88:	8a 12       	call	r10		;
 b8a:	4c 49       	mov.b	r9,	r12	;
 b8c:	8a 12       	call	r10		;
 b8e:	30 40 bc 0d 	br	#0x0dbc		;

00000b92 <neo430_uart_print_hex_dword>:
 b92:	0a 12       	push	r10		;
 b94:	09 12       	push	r9		;
 b96:	08 12       	push	r8		;
 b98:	09 4c       	mov	r12,	r9	;
 b9a:	08 4d       	mov	r13,	r8	;
 b9c:	0c 4d       	mov	r13,	r12	;
 b9e:	7d 42       	mov.b	#8,	r13	;r2 As==11
 ba0:	b0 12 dc 0d 	call	#3548		;#0x0ddc
 ba4:	3a 40 5c 0b 	mov	#2908,	r10	;#0x0b5c
 ba8:	8a 12       	call	r10		;
 baa:	4c 48       	mov.b	r8,	r12	;
 bac:	8a 12       	call	r10		;
 bae:	0c 49       	mov	r9,	r12	;
 bb0:	7d 42       	mov.b	#8,	r13	;r2 As==11
 bb2:	b0 12 dc 0d 	call	#3548		;#0x0ddc
 bb6:	8a 12       	call	r10		;
 bb8:	4c 49       	mov.b	r9,	r12	;
 bba:	8a 12       	call	r10		;
 bbc:	30 40 ba 0d 	br	#0x0dba		;

00000bc0 <neo430_itoa>:
 bc0:	0a 12       	push	r10		;
 bc2:	09 12       	push	r9		;
 bc4:	08 12       	push	r8		;
 bc6:	07 12       	push	r7		;
 bc8:	06 12       	push	r6		;
 bca:	05 12       	push	r5		;
 bcc:	04 12       	push	r4		;
 bce:	31 80 18 00 	sub	#24,	r1	;#0x0018
 bd2:	08 4c       	mov	r12,	r8	;
 bd4:	09 4d       	mov	r13,	r9	;
 bd6:	81 4e 00 00 	mov	r14,	0(r1)	;
 bda:	0a 4f       	mov	r15,	r10	;
 bdc:	7e 40 0a 00 	mov.b	#10,	r14	;#0x000a
 be0:	3d 40 fb 0e 	mov	#3835,	r13	;#0x0efb
 be4:	0c 41       	mov	r1,	r12	;
 be6:	3c 50 03 00 	add	#3,	r12	;
 bea:	b0 12 88 0e 	call	#3720		;#0x0e88
 bee:	c1 43 17 00 	mov.b	#0,	23(r1)	;r3 As==00, 0x0017
 bf2:	ca 43 0a 00 	mov.b	#0,	10(r10)	;r3 As==00, 0x000a
 bf6:	47 43       	clr.b	r7		;
 bf8:	34 40 a4 0d 	mov	#3492,	r4	;#0x0da4
 bfc:	36 40 96 0d 	mov	#3478,	r6	;#0x0d96

00000c00 <.L63>:
 c00:	75 40 0d 00 	mov.b	#13,	r5	;#0x000d
 c04:	05 51       	add	r1,	r5	;
 c06:	05 57       	add	r7,	r5	;
 c08:	7e 40 0a 00 	mov.b	#10,	r14	;#0x000a
 c0c:	4f 43       	clr.b	r15		;
 c0e:	0c 48       	mov	r8,	r12	;
 c10:	0d 49       	mov	r9,	r13	;
 c12:	84 12       	call	r4		;
 c14:	7d 40 03 00 	mov.b	#3,	r13	;
 c18:	0d 51       	add	r1,	r13	;
 c1a:	0c 5d       	add	r13,	r12	;
 c1c:	e5 4c 00 00 	mov.b	@r12,	0(r5)	;
 c20:	7e 40 0a 00 	mov.b	#10,	r14	;#0x000a
 c24:	4f 43       	clr.b	r15		;
 c26:	0c 48       	mov	r8,	r12	;
 c28:	0d 49       	mov	r9,	r13	;
 c2a:	86 12       	call	r6		;
 c2c:	08 4c       	mov	r12,	r8	;
 c2e:	09 4d       	mov	r13,	r9	;
 c30:	17 53       	inc	r7		;
 c32:	37 90 0a 00 	cmp	#10,	r7	;#0x000a
 c36:	e4 23       	jnz	$-54     	;abs 0xc00
 c38:	0d 41       	mov	r1,	r13	;
 c3a:	3d 50 16 00 	add	#22,	r13	;#0x0016
 c3e:	7c 40 09 00 	mov.b	#9,	r12	;

00000c42 <.L64>:
 c42:	2c 91       	cmp	@r1,	r12	;
 c44:	17 20       	jnz	$+48     	;abs 0xc74

00000c46 <.L65>:
 c46:	4d 43       	clr.b	r13		;

00000c48 <.L68>:
 c48:	7e 40 0d 00 	mov.b	#13,	r14	;#0x000d
 c4c:	0e 51       	add	r1,	r14	;
 c4e:	0e 5c       	add	r12,	r14	;
 c50:	6e 4e       	mov.b	@r14,	r14	;
 c52:	0e 93       	cmp	#0,	r14	;r3 As==00
 c54:	05 24       	jz	$+12     	;abs 0xc60
 c56:	0f 4a       	mov	r10,	r15	;
 c58:	0f 5d       	add	r13,	r15	;
 c5a:	cf 4e 00 00 	mov.b	r14,	0(r15)	;
 c5e:	1d 53       	inc	r13		;

00000c60 <.L67>:
 c60:	3c 53       	add	#-1,	r12	;r3 As==11
 c62:	3c 93       	cmp	#-1,	r12	;r3 As==11
 c64:	f1 23       	jnz	$-28     	;abs 0xc48
 c66:	0a 5d       	add	r13,	r10	;
 c68:	ca 43 00 00 	mov.b	#0,	0(r10)	;r3 As==00
 c6c:	31 50 18 00 	add	#24,	r1	;#0x0018
 c70:	30 40 b2 0d 	br	#0x0db2		;

00000c74 <.L66>:
 c74:	0e 4c       	mov	r12,	r14	;
 c76:	3e 53       	add	#-1,	r14	;r3 As==11
 c78:	fd 90 30 00 	cmp.b	#48,	0(r13)	;#0x0030
 c7c:	00 00 
 c7e:	e3 23       	jnz	$-56     	;abs 0xc46
 c80:	cd 43 00 00 	mov.b	#0,	0(r13)	;r3 As==00
 c84:	3d 53       	add	#-1,	r13	;r3 As==11
 c86:	0c 4e       	mov	r14,	r12	;
 c88:	30 40 42 0c 	br	#0x0c42		;

00000c8c <neo430_spi_enable>:
 c8c:	3c f0 ff 00 	and	#255,	r12	;#0x00ff
 c90:	3d 40 ac ff 	mov	#-84,	r13	;#0xffac
 c94:	8d 43 00 00 	mov	#0,	0(r13)	;r3 As==00
 c98:	0c 5c       	rla	r12		;
 c9a:	0c 5c       	rla	r12		;
 c9c:	0c 5c       	rla	r12		;
 c9e:	0c 5c       	rla	r12		;
 ca0:	0c 5c       	rla	r12		;
 ca2:	0c 5c       	rla	r12		;
 ca4:	0c 5c       	rla	r12		;
 ca6:	0c 5c       	rla	r12		;
 ca8:	0c 5c       	rla	r12		;
 caa:	3c d0 40 00 	bis	#64,	r12	;#0x0040
 cae:	8d 4c 00 00 	mov	r12,	0(r13)	;
 cb2:	30 41       	ret			

00000cb4 <neo430_spi_cs_dis>:
 cb4:	b2 f0 c0 ff 	and	#-64,	&0xffac	;#0xffc0
 cb8:	ac ff 
 cba:	30 41       	ret			

00000cbc <neo430_spi_trans>:
 cbc:	3d 40 ae ff 	mov	#-82,	r13	;#0xffae
 cc0:	8d 4c 00 00 	mov	r12,	0(r13)	;
 cc4:	3e 40 ac ff 	mov	#-84,	r14	;#0xffac

00000cc8 <.L6>:
 cc8:	2c 4e       	mov	@r14,	r12	;
 cca:	0c 93       	cmp	#0,	r12	;r3 As==00
 ccc:	fd 3b       	jl	$-4      	;abs 0xcc8
 cce:	2c 4d       	mov	@r13,	r12	;
 cd0:	30 41       	ret			

00000cd2 <neo430_gpio_pin_set>:
 cd2:	0a 12       	push	r10		;
 cd4:	09 12       	push	r9		;
 cd6:	4d 4c       	mov.b	r12,	r13	;
 cd8:	3a 40 b4 ff 	mov	#-76,	r10	;#0xffb4
 cdc:	29 4a       	mov	@r10,	r9	;
 cde:	5c 43       	mov.b	#1,	r12	;r3 As==01
 ce0:	b0 12 c6 0d 	call	#3526		;#0x0dc6
 ce4:	0c d9       	bis	r9,	r12	;
 ce6:	8a 4c 00 00 	mov	r12,	0(r10)	;
 cea:	30 40 bc 0d 	br	#0x0dbc		;

00000cee <neo430_gpio_port_set>:
 cee:	82 4c b4 ff 	mov	r12,	&0xffb4	;
 cf2:	30 41       	ret			

00000cf4 <neo430_dint>:
 cf4:	32 c2       	dint			
 cf6:	03 43       	nop			
 cf8:	30 41       	ret			

00000cfa <neo430_bswap>:
 cfa:	8c 10       	swpb	r12		;
 cfc:	30 41       	ret			

00000cfe <neo430_wdt_disable>:
 cfe:	b2 40 00 47 	mov	#18176,	&0xffbe	;#0x4700
 d02:	be ff 
 d04:	30 41       	ret			

00000d06 <udivmodsi4>:
 d06:	0a 12       	push	r10		;

00000d08 <.LCFI0>:
 d08:	09 12       	push	r9		;

00000d0a <.LCFI1>:
 d0a:	08 12       	push	r8		;

00000d0c <.LCFI2>:
 d0c:	07 12       	push	r7		;

00000d0e <.LCFI3>:
 d0e:	06 12       	push	r6		;

00000d10 <.LCFI4>:
 d10:	05 12       	push	r5		;

00000d12 <.LCFI5>:
 d12:	0a 4c       	mov	r12,	r10	;
 d14:	0b 4d       	mov	r13,	r11	;

00000d16 <.LVL1>:
 d16:	7d 40 21 00 	mov.b	#33,	r13	;#0x0021

00000d1a <.Loc.35.1>:
 d1a:	58 43       	mov.b	#1,	r8	;r3 As==01
 d1c:	49 43       	clr.b	r9		;

00000d1e <.Loc.38.1>:
 d1e:	07 4b       	mov	r11,	r7	;

00000d20 <.L2>:
 d20:	0f 9b       	cmp	r11,	r15	;
 d22:	04 28       	jnc	$+10     	;abs 0xd2c
 d24:	07 9f       	cmp	r15,	r7	;
 d26:	07 20       	jnz	$+16     	;abs 0xd36
 d28:	0e 9a       	cmp	r10,	r14	;
 d2a:	05 2c       	jc	$+12     	;abs 0xd36

00000d2c <.L15>:
 d2c:	3d 53       	add	#-1,	r13	;r3 As==11

00000d2e <.Loc.38.1>:
 d2e:	0d 93       	cmp	#0,	r13	;r3 As==00
 d30:	2f 24       	jz	$+96     	;abs 0xd90

00000d32 <.Loc.38.1>:
 d32:	0f 93       	cmp	#0,	r15	;r3 As==00
 d34:	0d 34       	jge	$+28     	;abs 0xd50

00000d36 <.L13>:
 d36:	4c 43       	clr.b	r12		;

00000d38 <.LVL3>:
 d38:	0d 4c       	mov	r12,	r13	;

00000d3a <.L8>:
 d3a:	07 48       	mov	r8,	r7	;
 d3c:	07 d9       	bis	r9,	r7	;
 d3e:	07 93       	cmp	#0,	r7	;r3 As==00
 d40:	15 20       	jnz	$+44     	;abs 0xd6c

00000d42 <.L5>:
 d42:	81 93 0e 00 	cmp	#0,	14(r1)	;r3 As==00, 0x000e
 d46:	02 24       	jz	$+6      	;abs 0xd4c
 d48:	0c 4a       	mov	r10,	r12	;
 d4a:	0d 4b       	mov	r11,	r13	;

00000d4c <.L1>:
 d4c:	30 40 b4 0d 	br	#0x0db4		;

00000d50 <.L6>:
 d50:	05 4e       	mov	r14,	r5	;
 d52:	06 4f       	mov	r15,	r6	;
 d54:	05 5e       	add	r14,	r5	;
 d56:	06 6f       	addc	r15,	r6	;
 d58:	0e 45       	mov	r5,	r14	;

00000d5a <.LVL7>:
 d5a:	0f 46       	mov	r6,	r15	;

00000d5c <.LVL8>:
 d5c:	05 48       	mov	r8,	r5	;
 d5e:	06 49       	mov	r9,	r6	;
 d60:	05 58       	add	r8,	r5	;
 d62:	06 69       	addc	r9,	r6	;
 d64:	08 45       	mov	r5,	r8	;

00000d66 <.LVL9>:
 d66:	09 46       	mov	r6,	r9	;

00000d68 <.LVL10>:
 d68:	30 40 20 0d 	br	#0x0d20		;

00000d6c <.L11>:
 d6c:	0b 9f       	cmp	r15,	r11	;
 d6e:	08 28       	jnc	$+18     	;abs 0xd80
 d70:	0f 9b       	cmp	r11,	r15	;
 d72:	02 20       	jnz	$+6      	;abs 0xd78
 d74:	0a 9e       	cmp	r14,	r10	;
 d76:	04 28       	jnc	$+10     	;abs 0xd80

00000d78 <.L16>:
 d78:	0a 8e       	sub	r14,	r10	;
 d7a:	0b 7f       	subc	r15,	r11	;

00000d7c <.Loc.48.1>:
 d7c:	0c d8       	bis	r8,	r12	;

00000d7e <.LVL13>:
 d7e:	0d d9       	bis	r9,	r13	;

00000d80 <.L9>:
 d80:	12 c3       	clrc			
 d82:	09 10       	rrc	r9		;
 d84:	08 10       	rrc	r8		;

00000d86 <.Loc.51.1>:
 d86:	12 c3       	clrc			
 d88:	0f 10       	rrc	r15		;
 d8a:	0e 10       	rrc	r14		;
 d8c:	30 40 3a 0d 	br	#0x0d3a		;

00000d90 <.L14>:
 d90:	0c 4d       	mov	r13,	r12	;

00000d92 <.LVL18>:
 d92:	30 40 42 0d 	br	#0x0d42		;

00000d96 <__mspabi_divlu>:
 d96:	21 83       	decd	r1		;

00000d98 <.LCFI18>:
 d98:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
 d9c:	b0 12 06 0d 	call	#3334		;#0x0d06

00000da0 <.LVL44>:
 da0:	21 53       	incd	r1		;
 da2:	30 41       	ret			

00000da4 <__mspabi_remul>:
 da4:	21 83       	decd	r1		;

00000da6 <.LCFI19>:
 da6:	91 43 00 00 	mov	#1,	0(r1)	;r3 As==01
 daa:	b0 12 06 0d 	call	#3334		;#0x0d06

00000dae <.LVL46>:
 dae:	21 53       	incd	r1		;
 db0:	30 41       	ret			

00000db2 <__mspabi_func_epilog_7>:
 db2:	34 41       	pop	r4		;

00000db4 <__mspabi_func_epilog_6>:
 db4:	35 41       	pop	r5		;

00000db6 <__mspabi_func_epilog_5>:
 db6:	36 41       	pop	r6		;

00000db8 <__mspabi_func_epilog_4>:
 db8:	37 41       	pop	r7		;

00000dba <__mspabi_func_epilog_3>:
 dba:	38 41       	pop	r8		;

00000dbc <__mspabi_func_epilog_2>:
 dbc:	39 41       	pop	r9		;

00000dbe <__mspabi_func_epilog_1>:
 dbe:	3a 41       	pop	r10		;
 dc0:	30 41       	ret			

00000dc2 <.L11>:
 dc2:	3d 53       	add	#-1,	r13	;r3 As==11
 dc4:	0c 5c       	rla	r12		;

00000dc6 <__mspabi_slli>:
 dc6:	0d 93       	cmp	#0,	r13	;r3 As==00
 dc8:	fc 23       	jnz	$-6      	;abs 0xdc2
 dca:	30 41       	ret			

00000dcc <.L11>:
 dcc:	3d 53       	add	#-1,	r13	;r3 As==11
 dce:	0c 11       	rra	r12		;

00000dd0 <__mspabi_srai>:
 dd0:	0d 93       	cmp	#0,	r13	;r3 As==00
 dd2:	fc 23       	jnz	$-6      	;abs 0xdcc
 dd4:	30 41       	ret			

00000dd6 <.L11>:
 dd6:	3d 53       	add	#-1,	r13	;r3 As==11
 dd8:	12 c3       	clrc			
 dda:	0c 10       	rrc	r12		;

00000ddc <__mspabi_srli>:
 ddc:	0d 93       	cmp	#0,	r13	;r3 As==00
 dde:	fb 23       	jnz	$-8      	;abs 0xdd6
 de0:	30 41       	ret			

00000de2 <.L12>:
 de2:	3e 53       	add	#-1,	r14	;r3 As==11
 de4:	12 c3       	clrc			
 de6:	0d 10       	rrc	r13		;
 de8:	0c 10       	rrc	r12		;

00000dea <__mspabi_srll>:
 dea:	0e 93       	cmp	#0,	r14	;r3 As==00
 dec:	fa 23       	jnz	$-10     	;abs 0xde2
 dee:	30 41       	ret			

00000df0 <__mspabi_mpyl>:
 df0:	0a 12       	push	r10		;

00000df2 <.LCFI0>:
 df2:	09 12       	push	r9		;

00000df4 <.LCFI1>:
 df4:	08 12       	push	r8		;

00000df6 <.LCFI2>:
 df6:	07 12       	push	r7		;

00000df8 <.LCFI3>:
 df8:	06 12       	push	r6		;

00000dfa <.LCFI4>:
 dfa:	0a 4c       	mov	r12,	r10	;
 dfc:	0b 4d       	mov	r13,	r11	;

00000dfe <.LVL1>:
 dfe:	7d 40 21 00 	mov.b	#33,	r13	;#0x0021

00000e02 <.Loc.30.1>:
 e02:	48 43       	clr.b	r8		;
 e04:	49 43       	clr.b	r9		;

00000e06 <.L2>:
 e06:	0c 4e       	mov	r14,	r12	;
 e08:	0c df       	bis	r15,	r12	;
 e0a:	0c 93       	cmp	#0,	r12	;r3 As==00
 e0c:	05 24       	jz	$+12     	;abs 0xe18
 e0e:	7d 53       	add.b	#-1,	r13	;r3 As==11

00000e10 <.LVL3>:
 e10:	3d f0 ff 00 	and	#255,	r13	;#0x00ff

00000e14 <.Loc.34.1>:
 e14:	0d 93       	cmp	#0,	r13	;r3 As==00
 e16:	04 20       	jnz	$+10     	;abs 0xe20

00000e18 <.L1>:
 e18:	0c 48       	mov	r8,	r12	;
 e1a:	0d 49       	mov	r9,	r13	;
 e1c:	30 40 b6 0d 	br	#0x0db6		;

00000e20 <.L6>:
 e20:	0c 4e       	mov	r14,	r12	;
 e22:	5c f3       	and.b	#1,	r12	;r3 As==01

00000e24 <.Loc.36.1>:
 e24:	0c 93       	cmp	#0,	r12	;r3 As==00
 e26:	02 24       	jz	$+6      	;abs 0xe2c

00000e28 <.Loc.37.1>:
 e28:	08 5a       	add	r10,	r8	;

00000e2a <.LVL4>:
 e2a:	09 6b       	addc	r11,	r9	;

00000e2c <.L3>:
 e2c:	06 4a       	mov	r10,	r6	;
 e2e:	07 4b       	mov	r11,	r7	;
 e30:	06 5a       	add	r10,	r6	;
 e32:	07 6b       	addc	r11,	r7	;
 e34:	0a 46       	mov	r6,	r10	;

00000e36 <.LVL6>:
 e36:	0b 47       	mov	r7,	r11	;

00000e38 <.LVL7>:
 e38:	12 c3       	clrc			
 e3a:	0f 10       	rrc	r15		;
 e3c:	0e 10       	rrc	r14		;

00000e3e <.LVL8>:
 e3e:	30 40 06 0e 	br	#0x0e06		;

00000e42 <__mspabi_mpyi>:
 e42:	0d 93       	cmp	#0,	r13	;r3 As==00
 e44:	0d 34       	jge	$+28     	;abs 0xe60

00000e46 <.Loc.13.1>:
 e46:	4e 43       	clr.b	r14		;
 e48:	0e 8d       	sub	r13,	r14	;
 e4a:	0d 4e       	mov	r14,	r13	;

00000e4c <.LVL2>:
 e4c:	5b 43       	mov.b	#1,	r11	;r3 As==01

00000e4e <.L2>:
 e4e:	7f 40 11 00 	mov.b	#17,	r15	;#0x0011

00000e52 <.Loc.9.1>:
 e52:	4e 43       	clr.b	r14		;

00000e54 <.L3>:
 e54:	0d 93       	cmp	#0,	r13	;r3 As==00
 e56:	07 20       	jnz	$+16     	;abs 0xe66

00000e58 <.L9>:
 e58:	0b 93       	cmp	#0,	r11	;r3 As==00
 e5a:	11 20       	jnz	$+36     	;abs 0xe7e

00000e5c <.L1>:
 e5c:	0c 4e       	mov	r14,	r12	;
 e5e:	30 41       	ret			

00000e60 <.L10>:
 e60:	4b 43       	clr.b	r11		;
 e62:	30 40 4e 0e 	br	#0x0e4e		;

00000e66 <.L5>:
 e66:	7f 53       	add.b	#-1,	r15	;r3 As==11

00000e68 <.LVL9>:
 e68:	3f f0 ff 00 	and	#255,	r15	;#0x00ff

00000e6c <.Loc.17.1>:
 e6c:	0f 93       	cmp	#0,	r15	;r3 As==00
 e6e:	f4 27       	jz	$-22     	;abs 0xe58

00000e70 <.Loc.19.1>:
 e70:	1d b3       	bit	#1,	r13	;r3 As==01
 e72:	01 24       	jz	$+4      	;abs 0xe76

00000e74 <.Loc.20.1>:
 e74:	0e 5c       	add	r12,	r14	;

00000e76 <.L4>:
 e76:	0c 5c       	rla	r12		;

00000e78 <.Loc.22.1>:
 e78:	0d 11       	rra	r13		;
 e7a:	30 40 54 0e 	br	#0x0e54		;

00000e7e <.L6>:
 e7e:	4c 43       	clr.b	r12		;

00000e80 <.LVL13>:
 e80:	0c 8e       	sub	r14,	r12	;
 e82:	0e 4c       	mov	r12,	r14	;

00000e84 <.LVL14>:
 e84:	30 40 5c 0e 	br	#0x0e5c		;

00000e88 <memcpy>:
 e88:	0a 12       	push	r10		;

00000e8a <.LCFI0>:
 e8a:	4f 43       	clr.b	r15		;

00000e8c <.L2>:
 e8c:	0e 9f       	cmp	r15,	r14	;
 e8e:	02 20       	jnz	$+6      	;abs 0xe94

00000e90 <.Loc.111.1>:
 e90:	3a 41       	pop	r10		;
 e92:	30 41       	ret			

00000e94 <.L3>:
 e94:	0b 4c       	mov	r12,	r11	;
 e96:	0b 5f       	add	r15,	r11	;

00000e98 <.Loc.67.1>:
 e98:	0a 4d       	mov	r13,	r10	;
 e9a:	0a 5f       	add	r15,	r10	;

00000e9c <.Loc.67.1>:
 e9c:	eb 4a 00 00 	mov.b	@r10,	0(r11)	;
 ea0:	1f 53       	inc	r15		;

00000ea2 <.LVL4>:
 ea2:	30 40 8c 0e 	br	#0x0e8c		;

Disassembly of section .rodata:

00000ea6 <_etext-0x60>:
 ea6:	0a 0a       	mova	@r10,	r10	;
 ea8:	42 4d       	mov.b	r13,	r2	;
 eaa:	53 20       	jnz	$+168    	;abs 0xf52
 eac:	49 32       	jn	$-876    	;abs 0xb40
 eae:	43 20       	jnz	$+136    	;abs 0xf36
 eb0:	74 65       	addc.b	@r5+,	r4	;
 eb2:	
Disassembly of section .bss:

0000c008 <serial>:
    c008:	00 00       	beq			
    c00a:	00 00       	beq			
    c00c:	00 00       	beq			
    c00e:	00 00       	beq			

0000c010 <la1_predec>:
    c010:	00 00       	beq			

0000c011 <ca_predec>:
    c011:	00 00       	beq			

0000c012 <la0_to_ah>:
    c012:	00 00       	beq			

0000c013 <v_to_dec>:
    c013:	00 00       	beq			

0000c014 <i_la1>:
    c014:	00 00       	beq			

0000c016 <i_ca>:
    c016:	00 00       	beq			

0000c018 <ca_post_dec>:
    c018:	00 00       	beq			

0000c019 <la1_postdec>:
    c019:	00 00       	beq			

0000c01a <i_la0>:
    c01a:	00 00       	beq			

0000c01c <la0_predec>:
    c01c:	00 00       	beq			

0000c01d <ha1_predec>:
    c01d:	00 00       	beq			

0000c01e <la1_to_ah>:
    c01e:	00 00       	beq			

0000c020 <i_ha1>:
    c020:	00 00       	beq			

0000c022 <la0_postdec>:
    c022:	00 00       	beq			

0000c023 <ha1_to_ah>:
    c023:	00 00       	beq			

0000c024 <ha0_postdec>:
    c024:	00 00       	beq			

0000c025 <ha0_to_ah>:
    c025:	00 00       	beq			

0000c026 <ha1_postdec>:
    c026:	00 00       	beq			

0000c027 <ha0_predec>:
    c027:	00 00       	beq			

0000c028 <v_diff>:
    c028:	00 00       	beq			

0000c029 <ca_to_ah>:
    c029:	00 00       	beq			

0000c02a <i_ha0>:
    c02a:	00 00       	beq			

Disassembly of section .MP430.attributes:

00000000 <.MP430.attributes>:
   0:	41 16       	popm.a	#5,	r5	;20-bit words
   2:	00 00       	beq			
   4:	00 6d       	addc	r13,	r0	;
   6:	
Disassembly of section .comment:

00000000 <.comment>:
   0:	47 43       	clr.b	r7		;
   2:	43 3a       	jl	$-888    	;abs 0xfffffffffffffc8a
   4:	20 28       	jnc	$+66     	;abs 0x46
   6:	4d 69       	addc.b	r9,	r13	;
   8:	74 74       	subc.b	@r4+,	r4	;
   a:	6f 20       	jnz	$+224    	;abs 0xea
   c:	