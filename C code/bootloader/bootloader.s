
main.elf:     file format elf32-msp430


Disassembly of section .image:

0000f000 <__boot_crt0>:
    f000:	31 40 fe bf 	mov	#-16386,r1	;#0xbffe
    f004:	11 52 fa ff 	add	&0xfffa,r1	;0xfffa
    f008:	30 40 de f4 	br	#0xf4de		;

0000f00c <timer_irq_handler>:
    f00c:	0f 12       	push	r15		;
    f00e:	0e 12       	push	r14		;
    f010:	0d 12       	push	r13		;
    f012:	0c 12       	push	r12		;
    f014:	0b 12       	push	r11		;
    f016:	92 53 04 c0 	inc	&0xc004		;
    f01a:	5c 43       	mov.b	#1,	r12	;r3 As==01
    f01c:	b0 12 1a f8 	call	#-2022		;#0xf81a
    f020:	3b 41       	pop	r11		;
    f022:	3c 41       	pop	r12		;
    f024:	3d 41       	pop	r13		;
    f026:	3e 41       	pop	r14		;
    f028:	3f 41       	pop	r15		;
    f02a:	00 13       	reti			

0000f02c <print_help>:
    f02c:	3c 40 66 f8 	mov	#-1946,	r12	;#0xf866
    f030:	b0 12 46 f7 	call	#-2234		;#0xf746
    f034:	30 41       	ret			

0000f036 <system_error>:
    f036:	4a 4c       	mov.b	r12,	r10	;
    f038:	3c 40 9c f8 	mov	#-1892,	r12	;#0xf89c
    f03c:	b0 12 46 f7 	call	#-2234		;#0xf746
    f040:	4c 4a       	mov.b	r10,	r12	;
    f042:	b0 12 98 f7 	call	#-2152		;#0xf798
    f046:	02 43       	clr	r2		;
    f048:	5c 43       	mov.b	#1,	r12	;r3 As==01
    f04a:	b0 12 14 f8 	call	#-2028		;#0xf814

0000f04e <.L4>:
    f04e:	30 40 4e f0 	br	#0xf04e		;

0000f052 <spi_flash_read_word>:
    f052:	4c 43       	clr.b	r12		;
    f054:	b0 12 fe f7 	call	#-2050		;#0xf7fe
    f058:	30 41       	ret			

0000f05a <get_image_word>:
    f05a:	0a 12       	push	r10		;
    f05c:	09 12       	push	r9		;
    f05e:	4c 93       	cmp.b	#0,	r12	;r3 As==00
    f060:	0b 20       	jnz	$+24     	;abs 0xf078
    f062:	3a 40 34 f7 	mov	#-2252,	r10	;#0xf734
    f066:	8a 12       	call	r10		;
    f068:	49 4c       	mov.b	r12,	r9	;
    f06a:	8a 12       	call	r10		;
    f06c:	4d 4c       	mov.b	r12,	r13	;
    f06e:	4c 49       	mov.b	r9,	r12	;
    f070:	b0 12 2a f8 	call	#-2006		;#0xf82a

0000f074 <.L6>:
    f074:	30 40 46 f8 	br	#0xf846		;

0000f078 <.L7>:
    f078:	b0 12 52 f0 	call	#-4014		;#0xf052
    f07c:	30 40 74 f0 	br	#0xf074		;

0000f080 <spi_flash_write_word>:
    f080:	fd 53 00 00 	add.b	#-1,	0(r13)	;r3 As==11
    f084:	b0 12 fe f7 	call	#-2050		;#0xf7fe
    f088:	4c 43       	clr.b	r12		;
    f08a:	30 41       	ret			

0000f08c <spi_flash_set_read_1st_addr>:
    f08c:	0a 12       	push	r10		;
    f08e:	09 12       	push	r9		;
    f090:	09 4c       	mov	r12,	r9	;
    f092:	3e 40 ac ff 	mov	#-84,	r14	;#0xffac
    f096:	be 40 40 20 	mov	#8256,	0(r14)	;#0x2040
    f09a:	00 00 
    f09c:	9e d3 00 00 	bis	#1,	0(r14)	;r3 As==01
    f0a0:	7e 40 10 00 	mov.b	#16,	r14	;#0x0010
    f0a4:	b0 12 60 f8 	call	#-1952		;#0xf860
    f0a8:	3c f0 ff 00 	and	#255,	r12	;#0x00ff
    f0ac:	3a 40 fe f7 	mov	#-2050,	r10	;#0xf7fe
    f0b0:	3c d0 00 03 	bis	#768,	r12	;#0x0300
    f0b4:	8a 12       	call	r10		;
    f0b6:	0c 49       	mov	r9,	r12	;
    f0b8:	8a 12       	call	r10		;
    f0ba:	30 40 46 f8 	br	#0xf846		;

0000f0be <get_image>:
    f0be:	0a 12       	push	r10		;
    f0c0:	09 12       	push	r9		;
    f0c2:	08 12       	push	r8		;
    f0c4:	07 12       	push	r7		;
    f0c6:	06 12       	push	r6		;
    f0c8:	05 12       	push	r5		;
    f0ca:	04 12       	push	r4		;
    f0cc:	21 83       	decd	r1		;
    f0ce:	48 4c       	mov.b	r12,	r8	;
    f0d0:	1a 42 f2 ff 	mov	&0xfff2,r10	;0xfff2
    f0d4:	3a f0 00 01 	and	#256,	r10	;#0x0100
    f0d8:	0a 93       	cmp	#0,	r10	;r3 As==00
    f0da:	03 24       	jz	$+8      	;abs 0xf0e2
    f0dc:	5c 43       	mov.b	#1,	r12	;r3 As==01

0000f0de <.L24>:
    f0de:	b0 12 36 f0 	call	#-4042		;#0xf036

0000f0e2 <.L12>:
    f0e2:	36 40 46 f7 	mov	#-2234,	r6	;#0xf746
    f0e6:	08 93       	cmp	#0,	r8	;r3 As==00
    f0e8:	0d 20       	jnz	$+28     	;abs 0xf104
    f0ea:	3c 40 a3 f8 	mov	#-1885,	r12	;#0xf8a3
    f0ee:	86 12       	call	r6		;

0000f0f0 <.L14>:
    f0f0:	39 40 5a f0 	mov	#-4006,	r9	;#0xf05a
    f0f4:	4c 48       	mov.b	r8,	r12	;
    f0f6:	89 12       	call	r9		;
    f0f8:	3c 90 fe ca 	cmp	#-13570,r12	;#0xcafe
    f0fc:	0d 24       	jz	$+28     	;abs 0xf118
    f0fe:	6c 43       	mov.b	#2,	r12	;r3 As==10
    f100:	30 40 de f0 	br	#0xf0de		;

0000f104 <.L13>:
    f104:	3c 40 b6 f8 	mov	#-1866,	r12	;#0xf8b6
    f108:	86 12       	call	r6		;
    f10a:	4c 43       	clr.b	r12		;
    f10c:	7d 40 05 00 	mov.b	#5,	r13	;
    f110:	b0 12 8c f0 	call	#-3956		;#0xf08c
    f114:	30 40 f0 f0 	br	#0xf0f0		;

0000f118 <.L15>:
    f118:	4c 48       	mov.b	r8,	r12	;
    f11a:	89 12       	call	r9		;
    f11c:	04 4c       	mov	r12,	r4	;
    f11e:	4c 48       	mov.b	r8,	r12	;
    f120:	89 12       	call	r9		;
    f122:	81 4c 00 00 	mov	r12,	0(r1)	;
    f126:	17 42 f6 ff 	mov	&0xfff6,r7	;0xfff6
    f12a:	07 94       	cmp	r4,	r7	;
    f12c:	0e 28       	jnc	$+30     	;abs 0xf14a
    f12e:	12 c3       	clrc			
    f130:	04 10       	rrc	r4		;
    f132:	05 4a       	mov	r10,	r5	;

0000f134 <.L17>:
    f134:	04 9a       	cmp	r10,	r4	;
    f136:	0c 20       	jnz	$+26     	;abs 0xf150
    f138:	12 c3       	clrc			
    f13a:	07 10       	rrc	r7		;

0000f13c <.L19>:
    f13c:	0a 97       	cmp	r7,	r10	;
    f13e:	12 28       	jnc	$+38     	;abs 0xf164
    f140:	25 91       	cmp	@r1,	r5	;
    f142:	17 24       	jz	$+48     	;abs 0xf172
    f144:	7c 42       	mov.b	#8,	r12	;r2 As==11
    f146:	30 40 de f0 	br	#0xf0de		;

0000f14a <.L16>:
    f14a:	6c 42       	mov.b	#4,	r12	;r2 As==10
    f14c:	30 40 de f0 	br	#0xf0de		;

0000f150 <.L18>:
    f150:	4c 48       	mov.b	r8,	r12	;
    f152:	89 12       	call	r9		;
    f154:	05 ec       	xor	r12,	r5	;
    f156:	0e 4a       	mov	r10,	r14	;
    f158:	0e 5a       	add	r10,	r14	;
    f15a:	8e 4c 00 00 	mov	r12,	0(r14)	;
    f15e:	1a 53       	inc	r10		;
    f160:	30 40 34 f1 	br	#0xf134		;

0000f164 <.L20>:
    f164:	0c 4a       	mov	r10,	r12	;
    f166:	0c 5a       	add	r10,	r12	;
    f168:	8c 43 00 00 	mov	#0,	0(r12)	;r3 As==00
    f16c:	1a 53       	inc	r10		;
    f16e:	30 40 3c f1 	br	#0xf13c		;

0000f172 <.L23>:
    f172:	3c 40 c1 f8 	mov	#-1855,	r12	;#0xf8c1
    f176:	86 12       	call	r6		;
    f178:	b0 12 f6 f7 	call	#-2058		;#0xf7f6
    f17c:	4c 43       	clr.b	r12		;
    f17e:	b0 12 ce f7 	call	#-2098		;#0xf7ce
    f182:	21 53       	incd	r1		;
    f184:	30 40 3c f8 	br	#0xf83c		;

0000f188 <spi_flash_read_status>:
    f188:	0a 12       	push	r10		;
    f18a:	92 d3 ac ff 	bis	#1,	&0xffac	;r3 As==01
    f18e:	3a 40 fe f7 	mov	#-2050,	r10	;#0xf7fe
    f192:	7c 40 05 00 	mov.b	#5,	r12	;
    f196:	8a 12       	call	r10		;
    f198:	4c 43       	clr.b	r12		;
    f19a:	8a 12       	call	r10		;
    f19c:	0a 4c       	mov	r12,	r10	;
    f19e:	b0 12 f6 f7 	call	#-2058		;#0xf7f6
    f1a2:	4c 4a       	mov.b	r10,	r12	;
    f1a4:	3a 41       	pop	r10		;
    f1a6:	30 41       	ret			

0000f1a8 <spi_flash_read_1st_id>:
    f1a8:	0a 12       	push	r10		;
    f1aa:	92 d3 ac ff 	bis	#1,	&0xffac	;r3 As==01
    f1ae:	3a 40 fe f7 	mov	#-2050,	r10	;#0xf7fe
    f1b2:	7c 40 9e 00 	mov.b	#158,	r12	;#0x009e
    f1b6:	8a 12       	call	r10		;
    f1b8:	4c 43       	clr.b	r12		;
    f1ba:	8a 12       	call	r10		;
    f1bc:	0a 4c       	mov	r12,	r10	;
    f1be:	b0 12 f6 f7 	call	#-2058		;#0xf7f6
    f1c2:	4c 4a       	mov.b	r10,	r12	;
    f1c4:	3a 41       	pop	r10		;
    f1c6:	30 41       	ret			

0000f1c8 <spi_flash_write_cmd>:
    f1c8:	92 d3 ac ff 	bis	#1,	&0xffac	;r3 As==01
    f1cc:	b0 12 fe f7 	call	#-2050		;#0xf7fe
    f1d0:	b0 12 f6 f7 	call	#-2058		;#0xf7f6
    f1d4:	30 41       	ret			

0000f1d6 <start_app>:
    f1d6:	7c 40 b9 00 	mov.b	#185,	r12	;#0x00b9
    f1da:	b0 12 c8 f1 	call	#-3640		;#0xf1c8
    f1de:	3c 40 c4 f8 	mov	#-1852,	r12	;#0xf8c4
    f1e2:	b0 12 46 f7 	call	#-2234		;#0xf746
    f1e6:	3d 40 a0 ff 	mov	#-96,	r13	;#0xffa0

0000f1ea <.L29>:
    f1ea:	2c 4d       	mov	@r13,	r12	;
    f1ec:	0c 93       	cmp	#0,	r12	;r3 As==00
    f1ee:	fd 3b       	jl	$-4      	;abs 0xf1ea
    f1f0:	32 40 00 40 	mov	#16384,	r2	;#0x4000

0000f1f4 <.L30>:
    f1f4:	00 43       	clr	r0		;
    f1f6:	30 40 f4 f1 	br	#0xf1f4		;

0000f1fa <spi_flash_set_write_1st_addr>:
    f1fa:	0a 12       	push	r10		;
    f1fc:	09 12       	push	r9		;
    f1fe:	0a 4c       	mov	r12,	r10	;
    f200:	4c 43       	clr.b	r12		;
    f202:	b0 12 ce f7 	call	#-2098		;#0xf7ce
    f206:	7c 40 06 00 	mov.b	#6,	r12	;
    f20a:	b0 12 c8 f1 	call	#-3640		;#0xf1c8
    f20e:	b0 12 88 f1 	call	#-3704		;#0xf188
    f212:	3c 40 ac ff 	mov	#-84,	r12	;#0xffac
    f216:	bc 40 40 20 	mov	#8256,	0(r12)	;#0x2040
    f21a:	00 00 
    f21c:	9c d3 00 00 	bis	#1,	0(r12)	;r3 As==01
    f220:	0c 4a       	mov	r10,	r12	;
    f222:	7d 42       	mov.b	#8,	r13	;r2 As==11
    f224:	b0 12 52 f8 	call	#-1966		;#0xf852
    f228:	39 40 fe f7 	mov	#-2050,	r9	;#0xf7fe
    f22c:	3c d0 00 02 	bis	#512,	r12	;#0x0200
    f230:	89 12       	call	r9		;
    f232:	0c 4a       	mov	r10,	r12	;
    f234:	0c 5a       	add	r10,	r12	;
    f236:	0c 5c       	rla	r12		;
    f238:	0c 5c       	rla	r12		;
    f23a:	0c 5c       	rla	r12		;
    f23c:	0c 5c       	rla	r12		;
    f23e:	0c 5c       	rla	r12		;
    f240:	0c 5c       	rla	r12		;
    f242:	0c 5c       	rla	r12		;
    f244:	89 12       	call	r9		;
    f246:	30 40 46 f8 	br	#0xf846		;

0000f24a <write_page>:
    f24a:	0a 12       	push	r10		;
    f24c:	09 12       	push	r9		;
    f24e:	08 12       	push	r8		;
    f250:	07 12       	push	r7		;
    f252:	06 12       	push	r6		;
    f254:	05 12       	push	r5		;
    f256:	04 12       	push	r4		;
    f258:	07 4c       	mov	r12,	r7	;
    f25a:	4a 43       	clr.b	r10		;
    f25c:	08 4a       	mov	r10,	r8	;
    f25e:	39 40 01 05 	mov	#1281,	r9	;#0x0501
    f262:	35 40 46 f7 	mov	#-2234,	r5	;#0xf746

0000f266 <.L34>:
    f266:	3d 40 f6 ff 	mov	#-10,	r13	;#0xfff6
    f26a:	2c 4d       	mov	@r13,	r12	;
    f26c:	0a 9c       	cmp	r12,	r10	;
    f26e:	03 28       	jnc	$+8      	;abs 0xf276
    f270:	0c 48       	mov	r8,	r12	;
    f272:	30 40 3c f8 	br	#0xf83c		;

0000f276 <.L38>:
    f276:	26 4a       	mov	@r10,	r6	;
    f278:	08 e6       	xor	r6,	r8	;
    f27a:	c7 93 00 00 	cmp.b	#0,	0(r7)	;r3 As==00
    f27e:	07 24       	jz	$+16     	;abs 0xf28e
    f280:	0d 47       	mov	r7,	r13	;
    f282:	0c 46       	mov	r6,	r12	;
    f284:	b0 12 80 f0 	call	#-3968		;#0xf080

0000f288 <.L36>:
    f288:	2a 53       	incd	r10		;
    f28a:	30 40 66 f2 	br	#0xf266		;

0000f28e <.L35>:
    f28e:	b0 12 f6 f7 	call	#-2058		;#0xf7f6
    f292:	3c 40 d1 f8 	mov	#-1839,	r12	;#0xf8d1
    f296:	85 12       	call	r5		;
    f298:	4c 49       	mov.b	r9,	r12	;
    f29a:	b0 12 98 f7 	call	#-2152		;#0xf798
    f29e:	4c 43       	clr.b	r12		;
    f2a0:	b0 12 ce f7 	call	#-2098		;#0xf7ce
    f2a4:	34 40 88 f1 	mov	#-3704,	r4	;#0xf188

0000f2a8 <.L37>:
    f2a8:	84 12       	call	r4		;
    f2aa:	4c 93       	cmp.b	#0,	r12	;r3 As==00
    f2ac:	fd 23       	jnz	$-4      	;abs 0xf2a8
    f2ae:	0c 49       	mov	r9,	r12	;
    f2b0:	b0 12 fa f1 	call	#-3590		;#0xf1fa
    f2b4:	19 53       	inc	r9		;
    f2b6:	f7 40 7f 00 	mov.b	#127,	0(r7)	;#0x007f
    f2ba:	00 00 
    f2bc:	0c 46       	mov	r6,	r12	;
    f2be:	b0 12 fe f7 	call	#-2050		;#0xf7fe
    f2c2:	30 40 88 f2 	br	#0xf288		;

0000f2c6 <spi_flash_adr_conv>:
    f2c6:	0a 12       	push	r10		;
    f2c8:	09 12       	push	r9		;
    f2ca:	08 12       	push	r8		;
    f2cc:	21 83       	decd	r1		;
    f2ce:	0a 4c       	mov	r12,	r10	;
    f2d0:	09 4e       	mov	r14,	r9	;
    f2d2:	08 4f       	mov	r15,	r8	;
    f2d4:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    f2d8:	8e 4c 00 00 	mov	r12,	0(r14)	;
    f2dc:	81 4d 00 00 	mov	r13,	0(r1)	;
    f2e0:	b0 12 26 f8 	call	#-2010		;#0xf826
    f2e4:	88 4c 00 00 	mov	r12,	0(r8)	;
    f2e8:	0c 4a       	mov	r10,	r12	;
    f2ea:	2d 41       	mov	@r1,	r13	;
    f2ec:	7e 40 10 00 	mov.b	#16,	r14	;#0x0010
    f2f0:	b0 12 60 f8 	call	#-1952		;#0xf860
    f2f4:	89 4c 00 00 	mov	r12,	0(r9)	;
    f2f8:	21 53       	incd	r1		;
    f2fa:	30 40 44 f8 	br	#0xf844		;

0000f2fe <spi_flash_write_byte>:
    f2fe:	0a 12       	push	r10		;
    f300:	09 12       	push	r9		;
    f302:	31 82       	sub	#8,	r1	;r2 As==11
    f304:	49 4e       	mov.b	r14,	r9	;
    f306:	6e 43       	mov.b	#2,	r14	;r3 As==10
    f308:	0e 51       	add	r1,	r14	;
    f30a:	81 4e 00 00 	mov	r14,	0(r1)	;
    f30e:	0f 41       	mov	r1,	r15	;
    f310:	2f 52       	add	#4,	r15	;r2 As==10
    f312:	0e 41       	mov	r1,	r14	;
    f314:	3e 50 06 00 	add	#6,	r14	;
    f318:	b0 12 c6 f2 	call	#-3386		;#0xf2c6
    f31c:	7c 40 06 00 	mov.b	#6,	r12	;
    f320:	b0 12 c8 f1 	call	#-3640		;#0xf1c8
    f324:	92 d3 ac ff 	bis	#1,	&0xffac	;r3 As==01
    f328:	3a 40 fe f7 	mov	#-2050,	r10	;#0xf7fe
    f32c:	6c 43       	mov.b	#2,	r12	;r3 As==10
    f32e:	8a 12       	call	r10		;
    f330:	1c 41 06 00 	mov	6(r1),	r12	;
    f334:	8a 12       	call	r10		;
    f336:	1c 41 04 00 	mov	4(r1),	r12	;
    f33a:	8a 12       	call	r10		;
    f33c:	1c 41 02 00 	mov	2(r1),	r12	;
    f340:	8a 12       	call	r10		;
    f342:	0c 49       	mov	r9,	r12	;
    f344:	8a 12       	call	r10		;
    f346:	b0 12 f6 f7 	call	#-2058		;#0xf7f6
    f34a:	3a 40 88 f1 	mov	#-3704,	r10	;#0xf188

0000f34e <.L43>:
    f34e:	8a 12       	call	r10		;
    f350:	4c 93       	cmp.b	#0,	r12	;r3 As==00
    f352:	fd 23       	jnz	$-4      	;abs 0xf34e
    f354:	31 52       	add	#8,	r1	;r2 As==11
    f356:	30 40 46 f8 	br	#0xf846		;

0000f35a <eeprom_write_word>:
    f35a:	0a 12       	push	r10		;
    f35c:	09 12       	push	r9		;
    f35e:	08 12       	push	r8		;
    f360:	07 12       	push	r7		;
    f362:	0a 4c       	mov	r12,	r10	;
    f364:	08 4d       	mov	r13,	r8	;
    f366:	07 4e       	mov	r14,	r7	;
    f368:	0c 4e       	mov	r14,	r12	;
    f36a:	b0 12 26 f8 	call	#-2010		;#0xf826
    f36e:	39 40 fe f2 	mov	#-3330,	r9	;#0xf2fe
    f372:	4e 4c       	mov.b	r12,	r14	;
    f374:	0c 4a       	mov	r10,	r12	;
    f376:	0d 48       	mov	r8,	r13	;
    f378:	89 12       	call	r9		;
    f37a:	4e 47       	mov.b	r7,	r14	;
    f37c:	0c 4a       	mov	r10,	r12	;
    f37e:	1c 53       	inc	r12		;
    f380:	0d 48       	mov	r8,	r13	;
    f382:	0d 63       	adc	r13		;
    f384:	89 12       	call	r9		;
    f386:	30 40 42 f8 	br	#0xf842		;

0000f38a <spi_flash_erase_sector>:
    f38a:	0a 12       	push	r10		;
    f38c:	09 12       	push	r9		;
    f38e:	08 12       	push	r8		;
    f390:	31 82       	sub	#8,	r1	;r2 As==11
    f392:	08 4c       	mov	r12,	r8	;
    f394:	09 4d       	mov	r13,	r9	;
    f396:	3a 40 46 f7 	mov	#-2234,	r10	;#0xf746
    f39a:	3c 40 dd f8 	mov	#-1827,	r12	;#0xf8dd
    f39e:	8a 12       	call	r10		;
    f3a0:	6c 43       	mov.b	#2,	r12	;r3 As==10
    f3a2:	0c 51       	add	r1,	r12	;
    f3a4:	81 4c 00 00 	mov	r12,	0(r1)	;
    f3a8:	0f 41       	mov	r1,	r15	;
    f3aa:	2f 52       	add	#4,	r15	;r2 As==10
    f3ac:	0e 41       	mov	r1,	r14	;
    f3ae:	3e 50 06 00 	add	#6,	r14	;
    f3b2:	0c 48       	mov	r8,	r12	;
    f3b4:	0d 49       	mov	r9,	r13	;
    f3b6:	b0 12 c6 f2 	call	#-3386		;#0xf2c6
    f3ba:	7c 40 06 00 	mov.b	#6,	r12	;
    f3be:	b0 12 c8 f1 	call	#-3640		;#0xf1c8
    f3c2:	92 d3 ac ff 	bis	#1,	&0xffac	;r3 As==01
    f3c6:	39 40 fe f7 	mov	#-2050,	r9	;#0xf7fe
    f3ca:	7c 40 d8 00 	mov.b	#216,	r12	;#0x00d8
    f3ce:	89 12       	call	r9		;
    f3d0:	1c 41 06 00 	mov	6(r1),	r12	;
    f3d4:	89 12       	call	r9		;
    f3d6:	1c 41 04 00 	mov	4(r1),	r12	;
    f3da:	89 12       	call	r9		;
    f3dc:	1c 41 02 00 	mov	2(r1),	r12	;
    f3e0:	89 12       	call	r9		;
    f3e2:	b0 12 f6 f7 	call	#-2058		;#0xf7f6
    f3e6:	39 40 88 f1 	mov	#-3704,	r9	;#0xf188

0000f3ea <.L47>:
    f3ea:	89 12       	call	r9		;
    f3ec:	4c 93       	cmp.b	#0,	r12	;r3 As==00
    f3ee:	fd 23       	jnz	$-4      	;abs 0xf3ea
    f3f0:	3c 40 c1 f8 	mov	#-1855,	r12	;#0xf8c1
    f3f4:	8a 12       	call	r10		;
    f3f6:	31 52       	add	#8,	r1	;r2 As==11
    f3f8:	30 40 44 f8 	br	#0xf844		;

0000f3fc <store_eeprom>:
    f3fc:	0a 12       	push	r10		;
    f3fe:	09 12       	push	r9		;
    f400:	08 12       	push	r8		;
    f402:	21 83       	decd	r1		;
    f404:	4c 43       	clr.b	r12		;
    f406:	7d 40 05 00 	mov.b	#5,	r13	;
    f40a:	b0 12 8a f3 	call	#-3190		;#0xf38a
    f40e:	3a 40 46 f7 	mov	#-2234,	r10	;#0xf746
    f412:	3c 40 e9 f8 	mov	#-1815,	r12	;#0xf8e9
    f416:	8a 12       	call	r10		;
    f418:	b0 12 a8 f1 	call	#-3672		;#0xf1a8
    f41c:	4c 93       	cmp.b	#0,	r12	;r3 As==00
    f41e:	02 20       	jnz	$+6      	;abs 0xf424
    f420:	b0 12 36 f0 	call	#-4042		;#0xf036

0000f424 <.L50>:
    f424:	f1 40 80 ff 	mov.b	#-128,	1(r1)	;#0xff80
    f428:	01 00 
    f42a:	3c 40 00 05 	mov	#1280,	r12	;#0x0500
    f42e:	b0 12 fa f1 	call	#-3590		;#0xf1fa
    f432:	39 40 80 f0 	mov	#-3968,	r9	;#0xf080
    f436:	0d 41       	mov	r1,	r13	;
    f438:	1d 53       	inc	r13		;
    f43a:	3c 40 fe ca 	mov	#-13570,r12	;#0xcafe
    f43e:	89 12       	call	r9		;
    f440:	0d 41       	mov	r1,	r13	;
    f442:	1d 53       	inc	r13		;
    f444:	1c 42 f6 ff 	mov	&0xfff6,r12	;0xfff6
    f448:	89 12       	call	r9		;
    f44a:	0d 41       	mov	r1,	r13	;
    f44c:	1d 53       	inc	r13		;
    f44e:	3c 43       	mov	#-1,	r12	;r3 As==11
    f450:	89 12       	call	r9		;
    f452:	0c 41       	mov	r1,	r12	;
    f454:	1c 53       	inc	r12		;
    f456:	b0 12 4a f2 	call	#-3510		;#0xf24a
    f45a:	09 4c       	mov	r12,	r9	;
    f45c:	b0 12 f6 f7 	call	#-2058		;#0xf7f6
    f460:	4c 43       	clr.b	r12		;
    f462:	b0 12 ce f7 	call	#-2098		;#0xf7ce
    f466:	38 40 88 f1 	mov	#-3704,	r8	;#0xf188

0000f46a <.L51>:
    f46a:	88 12       	call	r8		;
    f46c:	4c 93       	cmp.b	#0,	r12	;r3 As==00
    f46e:	fd 23       	jnz	$-4      	;abs 0xf46a
    f470:	0e 49       	mov	r9,	r14	;
    f472:	6c 42       	mov.b	#4,	r12	;r2 As==10
    f474:	7d 40 05 00 	mov.b	#5,	r13	;
    f478:	b0 12 5a f3 	call	#-3238		;#0xf35a
    f47c:	3c 40 f5 f8 	mov	#-1803,	r12	;#0xf8f5
    f480:	8a 12       	call	r10		;
    f482:	21 53       	incd	r1		;
    f484:	30 40 44 f8 	br	#0xf844		;

0000f488 <prog_ser>:
    f488:	0a 12       	push	r10		;
    f48a:	09 12       	push	r9		;
    f48c:	08 12       	push	r8		;
    f48e:	07 12       	push	r7		;
    f490:	06 12       	push	r6		;
    f492:	05 12       	push	r5		;
    f494:	04 12       	push	r4		;
    f496:	4c 43       	clr.b	r12		;
    f498:	6d 42       	mov.b	#4,	r13	;r2 As==10
    f49a:	b0 12 8a f3 	call	#-3190		;#0xf38a
    f49e:	3a 40 46 f7 	mov	#-2234,	r10	;#0xf746
    f4a2:	3c 40 f9 f8 	mov	#-1799,	r12	;#0xf8f9
    f4a6:	8a 12       	call	r10		;
    f4a8:	48 43       	clr.b	r8		;
    f4aa:	69 42       	mov.b	#4,	r9	;r2 As==10
    f4ac:	37 40 34 f7 	mov	#-2252,	r7	;#0xf734
    f4b0:	36 40 20 f7 	mov	#-2272,	r6	;#0xf720
    f4b4:	35 40 fe f2 	mov	#-3330,	r5	;#0xf2fe

0000f4b8 <.L55>:
    f4b8:	87 12       	call	r7		;
    f4ba:	44 4c       	mov.b	r12,	r4	;
    f4bc:	86 12       	call	r6		;
    f4be:	4e 44       	mov.b	r4,	r14	;
    f4c0:	0c 48       	mov	r8,	r12	;
    f4c2:	0d 49       	mov	r9,	r13	;
    f4c4:	85 12       	call	r5		;
    f4c6:	18 53       	inc	r8		;
    f4c8:	09 63       	adc	r9		;
    f4ca:	38 90 06 00 	cmp	#6,	r8	;
    f4ce:	f4 23       	jnz	$-22     	;abs 0xf4b8
    f4d0:	29 92       	cmp	#4,	r9	;r2 As==10
    f4d2:	f2 23       	jnz	$-26     	;abs 0xf4b8
    f4d4:	3c 40 ff f8 	mov	#-1793,	r12	;#0xf8ff
    f4d8:	8a 12       	call	r10		;
    f4da:	30 40 3c f8 	br	#0xf83c		;

0000f4de <main>:
    f4de:	0a 12       	push	r10		;
    f4e0:	09 12       	push	r9		;
    f4e2:	08 12       	push	r8		;
    f4e4:	07 12       	push	r7		;
    f4e6:	06 12       	push	r6		;
    f4e8:	05 12       	push	r5		;
    f4ea:	04 12       	push	r4		;
    f4ec:	b0 12 34 f8 	call	#-1996		;#0xf834
    f4f0:	32 40 00 c0 	mov	#-16384,r2	;#0xc000
    f4f4:	82 43 ec ff 	mov	#0,	&0xffec	;r3 As==00
    f4f8:	82 43 90 ff 	mov	#0,	&0xff90	;r3 As==00
    f4fc:	82 43 e0 ff 	mov	#0,	&0xffe0	;r3 As==00
    f500:	82 43 e8 ff 	mov	#0,	&0xffe8	;r3 As==00
    f504:	82 43 ee ff 	mov	#0,	&0xffee	;r3 As==00
    f508:	82 43 88 ff 	mov	#0,	&0xff88	;r3 As==00
    f50c:	82 43 b0 ff 	mov	#0,	&0xffb0	;r3 As==00
    f510:	5c 43       	mov.b	#1,	r12	;r3 As==01
    f512:	b0 12 14 f8 	call	#-2028		;#0xf814
    f516:	b2 40 0c f0 	mov	#-4084,	&0xc000	;#0xf00c
    f51a:	00 c0 
    f51c:	3c 40 00 4b 	mov	#19200,	r12	;#0x4b00
    f520:	4d 43       	clr.b	r13		;
    f522:	b0 12 a0 f6 	call	#-2400		;#0xf6a0
    f526:	b0 12 40 f7 	call	#-2240		;#0xf740
    f52a:	37 40 ce f7 	mov	#-2098,	r7	;#0xf7ce
    f52e:	4c 43       	clr.b	r12		;
    f530:	87 12       	call	r7		;
    f532:	82 43 b8 ff 	mov	#0,	&0xffb8	;r3 As==00
    f536:	38 40 fe ff 	mov	#-2,	r8	;#0xfffe
    f53a:	2c 48       	mov	@r8,	r12	;
    f53c:	0c 5c       	rla	r12		;
    f53e:	0c 5c       	rla	r12		;
    f540:	3c 53       	add	#-1,	r12	;r3 As==11
    f542:	82 4c bc ff 	mov	r12,	&0xffbc	;
    f546:	b2 40 ff 00 	mov	#255,	&0xffb8	;#0x00ff
    f54a:	b8 ff 
    f54c:	b0 12 20 f8 	call	#-2016		;#0xf820
    f550:	7c 40 ab 00 	mov.b	#171,	r12	;#0x00ab
    f554:	b0 12 c8 f1 	call	#-3640		;#0xf1c8
    f558:	3a 40 46 f7 	mov	#-2234,	r10	;#0xf746
    f55c:	3c 40 04 f9 	mov	#-1788,	r12	;#0xf904
    f560:	8a 12       	call	r10		;
    f562:	39 40 b4 f7 	mov	#-2124,	r9	;#0xf7b4
    f566:	1c 42 f0 ff 	mov	&0xfff0,r12	;0xfff0
    f56a:	89 12       	call	r9		;
    f56c:	3c 40 32 f9 	mov	#-1742,	r12	;#0xf932
    f570:	8a 12       	call	r10		;
    f572:	1c 42 f4 ff 	mov	&0xfff4,r12	;0xfff4
    f576:	89 12       	call	r9		;
    f578:	3c 40 3b f9 	mov	#-1733,	r12	;#0xf93b
    f57c:	8a 12       	call	r10		;
    f57e:	2c 48       	mov	@r8,	r12	;
    f580:	89 12       	call	r9		;
    f582:	1c 42 fc ff 	mov	&0xfffc,r12	;0xfffc
    f586:	89 12       	call	r9		;
    f588:	3c 40 44 f9 	mov	#-1724,	r12	;#0xf944
    f58c:	8a 12       	call	r10		;
    f58e:	1c 42 f6 ff 	mov	&0xfff6,r12	;0xfff6
    f592:	89 12       	call	r9		;
    f594:	3c 40 4d f9 	mov	#-1715,	r12	;#0xf94d
    f598:	8a 12       	call	r10		;
    f59a:	1c 42 fa ff 	mov	&0xfffa,r12	;0xfffa
    f59e:	89 12       	call	r9		;
    f5a0:	3c 40 56 f9 	mov	#-1706,	r12	;#0xf956
    f5a4:	8a 12       	call	r10		;
    f5a6:	1c 42 f2 ff 	mov	&0xfff2,r12	;0xfff2
    f5aa:	89 12       	call	r9		;
    f5ac:	3c 40 5f f9 	mov	#-1697,	r12	;#0xf95f
    f5b0:	8a 12       	call	r10		;
    f5b2:	4c 43       	clr.b	r12		;
    f5b4:	6d 42       	mov.b	#4,	r13	;r2 As==10
    f5b6:	b0 12 8c f0 	call	#-3956		;#0xf08c
    f5ba:	38 40 52 f0 	mov	#-4014,	r8	;#0xf052
    f5be:	88 12       	call	r8		;
    f5c0:	06 4c       	mov	r12,	r6	;
    f5c2:	7d 42       	mov.b	#8,	r13	;r2 As==11
    f5c4:	b0 12 52 f8 	call	#-1966		;#0xf852
    f5c8:	39 40 20 f7 	mov	#-2272,	r9	;#0xf720
    f5cc:	89 12       	call	r9		;
    f5ce:	4c 46       	mov.b	r6,	r12	;
    f5d0:	89 12       	call	r9		;
    f5d2:	88 12       	call	r8		;
    f5d4:	06 4c       	mov	r12,	r6	;
    f5d6:	7d 42       	mov.b	#8,	r13	;r2 As==11
    f5d8:	b0 12 52 f8 	call	#-1966		;#0xf852
    f5dc:	89 12       	call	r9		;
    f5de:	4c 46       	mov.b	r6,	r12	;
    f5e0:	89 12       	call	r9		;
    f5e2:	88 12       	call	r8		;
    f5e4:	08 4c       	mov	r12,	r8	;
    f5e6:	7d 42       	mov.b	#8,	r13	;r2 As==11
    f5e8:	b0 12 52 f8 	call	#-1966		;#0xf852
    f5ec:	89 12       	call	r9		;
    f5ee:	4c 48       	mov.b	r8,	r12	;
    f5f0:	89 12       	call	r9		;
    f5f2:	b0 12 f6 f7 	call	#-2058		;#0xf7f6
    f5f6:	4c 43       	clr.b	r12		;
    f5f8:	87 12       	call	r7		;
    f5fa:	82 43 04 c0 	mov	#0,	&0xc004	;r3 As==00
    f5fe:	3c 40 66 f9 	mov	#-1690,	r12	;#0xf966
    f602:	8a 12       	call	r10		;
    f604:	3e 40 04 c0 	mov	#-16380,r14	;#0xc004
    f608:	3d 40 a2 ff 	mov	#-94,	r13	;#0xffa2

0000f60c <.L58>:
    f60c:	2c 4e       	mov	@r14,	r12	;
    f60e:	3c 90 10 00 	cmp	#16,	r12	;#0x0010
    f612:	08 20       	jnz	$+18     	;abs 0xf624
    f614:	5c 43       	mov.b	#1,	r12	;r3 As==01
    f616:	b0 12 be f0 	call	#-3906		;#0xf0be
    f61a:	3c 40 8e f9 	mov	#-1650,	r12	;#0xf98e
    f61e:	8a 12       	call	r10		;

0000f620 <.L68>:
    f620:	b0 12 d6 f1 	call	#-3626		;#0xf1d6

0000f624 <.L57>:
    f624:	2c 4d       	mov	@r13,	r12	;
    f626:	0c 93       	cmp	#0,	r12	;r3 As==00
    f628:	f1 37       	jge	$-28     	;abs 0xf60c
    f62a:	37 40 2c f0 	mov	#-4052,	r7	;#0xf02c
    f62e:	87 12       	call	r7		;
    f630:	36 40 34 f7 	mov	#-2252,	r6	;#0xf734
    f634:	35 40 88 f4 	mov	#-2936,	r5	;#0xf488
    f638:	34 40 fc f3 	mov	#-3076,	r4	;#0xf3fc

0000f63c <.L59>:
    f63c:	3c 40 90 f9 	mov	#-1648,	r12	;#0xf990
    f640:	8a 12       	call	r10		;
    f642:	86 12       	call	r6		;
    f644:	48 4c       	mov.b	r12,	r8	;
    f646:	89 12       	call	r9		;
    f648:	3c 40 8e f9 	mov	#-1650,	r12	;#0xf98e
    f64c:	8a 12       	call	r10		;
    f64e:	78 90 72 00 	cmp.b	#114,	r8	;#0x0072
    f652:	04 20       	jnz	$+10     	;abs 0xf65c
    f654:	30 40 00 f0 	br	#0xf000		;
    f658:	30 40 3c f6 	br	#0xf63c		;

0000f65c <.L60>:
    f65c:	78 90 68 00 	cmp.b	#104,	r8	;#0x0068
    f660:	03 20       	jnz	$+8      	;abs 0xf668
    f662:	87 12       	call	r7		;
    f664:	30 40 3c f6 	br	#0xf63c		;

0000f668 <.L62>:
    f668:	78 90 75 00 	cmp.b	#117,	r8	;#0x0075
    f66c:	05 20       	jnz	$+12     	;abs 0xf678
    f66e:	4c 43       	clr.b	r12		;
    f670:	b0 12 be f0 	call	#-3906		;#0xf0be
    f674:	30 40 3c f6 	br	#0xf63c		;

0000f678 <.L63>:
    f678:	78 90 70 00 	cmp.b	#112,	r8	;#0x0070
    f67c:	03 20       	jnz	$+8      	;abs 0xf684
    f67e:	84 12       	call	r4		;
    f680:	30 40 3c f6 	br	#0xf63c		;

0000f684 <.L64>:
    f684:	78 90 65 00 	cmp.b	#101,	r8	;#0x0065
    f688:	cb 27       	jz	$-104    	;abs 0xf620
    f68a:	78 90 73 00 	cmp.b	#115,	r8	;#0x0073
    f68e:	03 20       	jnz	$+8      	;abs 0xf696
    f690:	85 12       	call	r5		;
    f692:	30 40 3c f6 	br	#0xf63c		;

0000f696 <.L66>:
    f696:	3c 40 98 f9 	mov	#-1640,	r12	;#0xf998
    f69a:	8a 12       	call	r10		;
    f69c:	30 40 3c f6 	br	#0xf63c		;

0000f6a0 <neo430_uart_setup>:
    f6a0:	0a 12       	push	r10		;
    f6a2:	09 12       	push	r9		;
    f6a4:	1a 42 fc ff 	mov	&0xfffc,r10	;0xfffc
    f6a8:	1b 42 fe ff 	mov	&0xfffe,r11	;0xfffe
    f6ac:	0e 4c       	mov	r12,	r14	;
    f6ae:	0e 5c       	add	r12,	r14	;
    f6b0:	0f 4d       	mov	r13,	r15	;
    f6b2:	0f 6d       	addc	r13,	r15	;
    f6b4:	4c 43       	clr.b	r12		;
    f6b6:	09 4f       	mov	r15,	r9	;

0000f6b8 <.L2>:
    f6b8:	0b 9f       	cmp	r15,	r11	;
    f6ba:	04 28       	jnc	$+10     	;abs 0xf6c4
    f6bc:	09 9b       	cmp	r11,	r9	;
    f6be:	1b 20       	jnz	$+56     	;abs 0xf6f6
    f6c0:	0a 9e       	cmp	r14,	r10	;
    f6c2:	19 2c       	jc	$+52     	;abs 0xf6f6

0000f6c4 <.L10>:
    f6c4:	4a 43       	clr.b	r10		;
    f6c6:	79 40 03 00 	mov.b	#3,	r9	;

0000f6ca <.L5>:
    f6ca:	7d 40 ff 00 	mov.b	#255,	r13	;#0x00ff
    f6ce:	0d 9c       	cmp	r12,	r13	;
    f6d0:	17 28       	jnc	$+48     	;abs 0xf700
    f6d2:	82 43 a0 ff 	mov	#0,	&0xffa0	;r3 As==00
    f6d6:	0d 4a       	mov	r10,	r13	;
    f6d8:	0d 5a       	add	r10,	r13	;
    f6da:	0d 5d       	rla	r13		;
    f6dc:	0d 5d       	rla	r13		;
    f6de:	0d 5d       	rla	r13		;
    f6e0:	0d 5d       	rla	r13		;
    f6e2:	0d 5d       	rla	r13		;
    f6e4:	0d 5d       	rla	r13		;
    f6e6:	0d 5d       	rla	r13		;
    f6e8:	0d dc       	bis	r12,	r13	;
    f6ea:	3d d0 00 10 	bis	#4096,	r13	;#0x1000
    f6ee:	82 4d a0 ff 	mov	r13,	&0xffa0	;
    f6f2:	30 40 46 f8 	br	#0xf846		;

0000f6f6 <.L3>:
    f6f6:	0a 8e       	sub	r14,	r10	;
    f6f8:	0b 7f       	subc	r15,	r11	;
    f6fa:	1c 53       	inc	r12		;
    f6fc:	30 40 b8 f6 	br	#0xf6b8		;

0000f700 <.L9>:
    f700:	6a 93       	cmp.b	#2,	r10	;r3 As==10
    f702:	02 24       	jz	$+6      	;abs 0xf708
    f704:	6a 92       	cmp.b	#4,	r10	;r2 As==10
    f706:	08 20       	jnz	$+18     	;abs 0xf718

0000f708 <.L6>:
    f708:	0d 49       	mov	r9,	r13	;
    f70a:	b0 12 52 f8 	call	#-1966		;#0xf852

0000f70e <.L8>:
    f70e:	5a 53       	inc.b	r10		;
    f710:	3a f0 ff 00 	and	#255,	r10	;#0x00ff
    f714:	30 40 ca f6 	br	#0xf6ca		;

0000f718 <.L7>:
    f718:	12 c3       	clrc			
    f71a:	0c 10       	rrc	r12		;
    f71c:	30 40 0e f7 	br	#0xf70e		;

0000f720 <neo430_uart_putc>:
    f720:	3c f0 ff 00 	and	#255,	r12	;#0x00ff
    f724:	3e 40 a0 ff 	mov	#-96,	r14	;#0xffa0

0000f728 <.L17>:
    f728:	2d 4e       	mov	@r14,	r13	;
    f72a:	0d 93       	cmp	#0,	r13	;r3 As==00
    f72c:	fd 3b       	jl	$-4      	;abs 0xf728
    f72e:	82 4c a2 ff 	mov	r12,	&0xffa2	;
    f732:	30 41       	ret			

0000f734 <neo430_uart_getc>:
    f734:	3d 40 a2 ff 	mov	#-94,	r13	;#0xffa2

0000f738 <.L20>:
    f738:	2c 4d       	mov	@r13,	r12	;
    f73a:	0c 93       	cmp	#0,	r12	;r3 As==00
    f73c:	fd 37       	jge	$-4      	;abs 0xf738
    f73e:	30 41       	ret			

0000f740 <neo430_uart_char_read>:
    f740:	1c 42 a2 ff 	mov	&0xffa2,r12	;0xffa2
    f744:	30 41       	ret			

0000f746 <neo430_uart_br_print>:
    f746:	0a 12       	push	r10		;
    f748:	09 12       	push	r9		;
    f74a:	08 12       	push	r8		;
    f74c:	07 12       	push	r7		;
    f74e:	09 4c       	mov	r12,	r9	;
    f750:	38 40 20 f7 	mov	#-2272,	r8	;#0xf720
    f754:	77 40 0d 00 	mov.b	#13,	r7	;#0x000d

0000f758 <.L28>:
    f758:	6a 49       	mov.b	@r9,	r10	;
    f75a:	0a 93       	cmp	#0,	r10	;r3 As==00
    f75c:	02 20       	jnz	$+6      	;abs 0xf762
    f75e:	30 40 42 f8 	br	#0xf842		;

0000f762 <.L30>:
    f762:	3a 90 0a 00 	cmp	#10,	r10	;#0x000a
    f766:	02 20       	jnz	$+6      	;abs 0xf76c
    f768:	4c 47       	mov.b	r7,	r12	;
    f76a:	88 12       	call	r8		;

0000f76c <.L29>:
    f76c:	4c 4a       	mov.b	r10,	r12	;
    f76e:	88 12       	call	r8		;
    f770:	19 53       	inc	r9		;
    f772:	30 40 58 f7 	br	#0xf758		;

0000f776 <neo430_uart_print_hex_char>:
    f776:	7c f0 0f 00 	and.b	#15,	r12	;#0x000f
    f77a:	7d 40 09 00 	mov.b	#9,	r13	;
    f77e:	4d 9c       	cmp.b	r12,	r13	;
    f780:	05 28       	jnc	$+12     	;abs 0xf78c
    f782:	3c 50 30 00 	add	#48,	r12	;#0x0030

0000f786 <.L49>:
    f786:	b0 12 20 f7 	call	#-2272		;#0xf720
    f78a:	30 41       	ret			

0000f78c <.L48>:
    f78c:	7c 50 57 00 	add.b	#87,	r12	;#0x0057
    f790:	3c f0 ff 00 	and	#255,	r12	;#0x00ff
    f794:	30 40 86 f7 	br	#0xf786		;

0000f798 <neo430_uart_print_hex_byte>:
    f798:	0a 12       	push	r10		;
    f79a:	09 12       	push	r9		;
    f79c:	49 4c       	mov.b	r12,	r9	;
    f79e:	0c 49       	mov	r9,	r12	;
    f7a0:	6d 42       	mov.b	#4,	r13	;r2 As==10
    f7a2:	b0 12 52 f8 	call	#-1966		;#0xf852
    f7a6:	3a 40 76 f7 	mov	#-2186,	r10	;#0xf776
    f7aa:	8a 12       	call	r10		;
    f7ac:	4c 49       	mov.b	r9,	r12	;
    f7ae:	8a 12       	call	r10		;
    f7b0:	30 40 46 f8 	br	#0xf846		;

0000f7b4 <neo430_uart_print_hex_word>:
    f7b4:	0a 12       	push	r10		;
    f7b6:	09 12       	push	r9		;
    f7b8:	09 4c       	mov	r12,	r9	;
    f7ba:	7d 42       	mov.b	#8,	r13	;r2 As==11
    f7bc:	b0 12 52 f8 	call	#-1966		;#0xf852
    f7c0:	3a 40 98 f7 	mov	#-2152,	r10	;#0xf798
    f7c4:	8a 12       	call	r10		;
    f7c6:	4c 49       	mov.b	r9,	r12	;
    f7c8:	8a 12       	call	r10		;
    f7ca:	30 40 46 f8 	br	#0xf846		;

0000f7ce <neo430_spi_enable>:
    f7ce:	3c f0 ff 00 	and	#255,	r12	;#0x00ff
    f7d2:	3d 40 ac ff 	mov	#-84,	r13	;#0xffac
    f7d6:	8d 43 00 00 	mov	#0,	0(r13)	;r3 As==00
    f7da:	0c 5c       	rla	r12		;
    f7dc:	0c 5c       	rla	r12		;
    f7de:	0c 5c       	rla	r12		;
    f7e0:	0c 5c       	rla	r12		;
    f7e2:	0c 5c       	rla	r12		;
    f7e4:	0c 5c       	rla	r12		;
    f7e6:	0c 5c       	rla	r12		;
    f7e8:	0c 5c       	rla	r12		;
    f7ea:	0c 5c       	rla	r12		;
    f7ec:	3c d0 40 00 	bis	#64,	r12	;#0x0040
    f7f0:	8d 4c 00 00 	mov	r12,	0(r13)	;
    f7f4:	30 41       	ret			

0000f7f6 <neo430_spi_cs_dis>:
    f7f6:	b2 f0 c0 ff 	and	#-64,	&0xffac	;#0xffc0
    f7fa:	ac ff 
    f7fc:	30 41       	ret			

0000f7fe <neo430_spi_trans>:
    f7fe:	3d 40 ae ff 	mov	#-82,	r13	;#0xffae
    f802:	8d 4c 00 00 	mov	r12,	0(r13)	;
    f806:	3e 40 ac ff 	mov	#-84,	r14	;#0xffac

0000f80a <.L6>:
    f80a:	2c 4e       	mov	@r14,	r12	;
    f80c:	0c 93       	cmp	#0,	r12	;r3 As==00
    f80e:	fd 3b       	jl	$-4      	;abs 0xf80a
    f810:	2c 4d       	mov	@r13,	r12	;
    f812:	30 41       	ret			

0000f814 <neo430_gpio_port_set>:
    f814:	82 4c b4 ff 	mov	r12,	&0xffb4	;
    f818:	30 41       	ret			

0000f81a <neo430_gpio_port_toggle>:
    f81a:	82 ec b4 ff 	xor	r12,	&0xffb4	;
    f81e:	30 41       	ret			

0000f820 <neo430_eint>:
    f820:	32 d2       	eint			
    f822:	03 43       	nop			
    f824:	30 41       	ret			

0000f826 <neo430_bswap>:
    f826:	8c 10       	swpb	r12		;
    f828:	30 41       	ret			

0000f82a <neo430_combine_bytes>:
    f82a:	4e 4c       	mov.b	r12,	r14	;
    f82c:	4c 4d       	mov.b	r13,	r12	;
    f82e:	8e 10       	swpb	r14		;
    f830:	0c de       	bis	r14,	r12	;
    f832:	30 41       	ret			

0000f834 <neo430_wdt_disable>:
    f834:	b2 40 00 47 	mov	#18176,	&0xffbe	;#0x4700
    f838:	be ff 
    f83a:	30 41       	ret			

0000f83c <__mspabi_func_epilog_7>:
    f83c:	34 41       	pop	r4		;

0000f83e <__mspabi_func_epilog_6>:
    f83e:	35 41       	pop	r5		;

0000f840 <__mspabi_func_epilog_5>:
    f840:	36 41       	pop	r6		;

0000f842 <__mspabi_func_epilog_4>:
    f842:	37 41       	pop	r7		;

0000f844 <__mspabi_func_epilog_3>:
    f844:	38 41       	pop	r8		;

0000f846 <__mspabi_func_epilog_2>:
    f846:	39 41       	pop	r9		;

0000f848 <__mspabi_func_epilog_1>:
    f848:	3a 41       	pop	r10		;
    f84a:	30 41       	ret			

0000f84c <.L11>:
    f84c:	3d 53       	add	#-1,	r13	;r3 As==11
    f84e:	12 c3       	clrc			
    f850:	0c 10       	rrc	r12		;

0000f852 <__mspabi_srli>:
    f852:	0d 93       	cmp	#0,	r13	;r3 As==00
    f854:	fb 23       	jnz	$-8      	;abs 0xf84c
    f856:	30 41       	ret			

0000f858 <.L12>:
    f858:	3e 53       	add	#-1,	r14	;r3 As==11
    f85a:	12 c3       	clrc			
    f85c:	0d 10       	rrc	r13		;
    f85e:	0c 10       	rrc	r12		;

0000f860 <__mspabi_srll>:
    f860:	0e 93       	cmp	#0,	r14	;r3 As==00
    f862:	fa 23       	jnz	$-10     	;abs 0xf858
    f864:	30 41       	ret			
    f866:	
Disassembly of section .comment:

00000000 <.comment>:
   0:	47 43       	clr.b	r7		;
   2:	43 3a       	jl	$-888    	;abs 0xfffffffffffffc8a
   4:	20 28       	jnc	$+66     	;abs 0x46
   6:	4d 69       	addc.b	r9,	r13	;
   8:	74 74       	subc.b	@r4+,	r4	;
   a:	6f 20       	jnz	$+224    	;abs 0xea
   c:	
Disassembly of section .MSP430.attributes:

00000000 <.MSP430.attributes>:
   0:	41 16       	popm.a	#5,	r5	;20-bit words
   2:	00 00       	beq			
   4:	00 6d       	addc	r13,	r0	;
   6:	