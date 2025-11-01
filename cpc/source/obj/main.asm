;--------------------------------------------------------
; File Created by SDCC : free open source ANSI-C Compiler
; Version 3.6.8 #9946 (Linux)
;--------------------------------------------------------
	.module main
	.optsdcc -mz80
	
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _main
	.globl _drawSpriteWithSinOffsetX
	.globl _drawSpriteWithSinOffset
	.globl _checkUserInput
	.globl _strcpy
	.globl _concatNum
	.globl _updateEntities
	.globl _cpct_getScreenPtr
	.globl _cpct_setPALColour
	.globl _cpct_setPalette
	.globl _cpct_fw2hw
	.globl _cpct_setVideoMode
	.globl _cpct_drawSprite
	.globl _cpct_isKeyPressed
	.globl _cpct_scanKeyboard_f
	.globl _cpct_memset
	.globl _cpct_disableFirmware
	.globl _frameCount
	.globl _EFFECT_3
	.globl _EFFECT_2
	.globl _EFFECT_1
;--------------------------------------------------------
; special function registers
;--------------------------------------------------------
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _DATA
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _INITIALIZED
_frameCount::
	.ds 2
;--------------------------------------------------------
; absolute external ram data
;--------------------------------------------------------
	.area _DABS (ABS)
;--------------------------------------------------------
; global & static initialisations
;--------------------------------------------------------
	.area _HOME
	.area _GSINIT
	.area _GSFINAL
	.area _GSINIT
;--------------------------------------------------------
; Home
;--------------------------------------------------------
	.area _HOME
	.area _HOME
;--------------------------------------------------------
; code
;--------------------------------------------------------
	.area _CODE
;src/main.c:34: void checkUserInput (f32 *ax, f32 *ay) {
;	---------------------------------
; Function checkUserInput
; ---------------------------------
_checkUserInput::
	push	ix
	ld	ix,#0
	add	ix,sp
	push	af
	push	af
;src/main.c:36: cpct_scanKeyboard_f();
	call	_cpct_scanKeyboard_f
;src/main.c:40: if      (cpct_isKeyPressed(Key_CursorRight) ) { *ax=0.5;  }
	ld	hl, #0x0200
	call	_cpct_isKeyPressed
	ld	c, l
	ld	l,4 (ix)
	ld	h,5 (ix)
	ld	a, c
	or	a, a
	jr	Z,00104$
	xor	a, a
	ld	(hl), a
	inc	hl
	ld	(hl), a
	inc	hl
	ld	(hl), #0x00
	inc	hl
	ld	(hl), #0x3f
	jr	00105$
00104$:
;src/main.c:41: else if (cpct_isKeyPressed(Key_CursorLeft)  ) { *ax=-0.5; }
	push	hl
	ld	hl, #0x0101
	call	_cpct_isKeyPressed
	ld	a, l
	pop	hl
	or	a, a
	jr	Z,00105$
	xor	a, a
	ld	(hl), a
	inc	hl
	ld	(hl), a
	inc	hl
	ld	(hl), #0x00
	inc	hl
	ld	(hl), #0xbf
00105$:
;src/main.c:42: if      (cpct_isKeyPressed(Key_CursorUp)    ) { *ay=-0.5; }
	ld	hl, #0x0100
	call	_cpct_isKeyPressed
	ld	c, l
	ld	l,6 (ix)
	ld	h,7 (ix)
	ld	a, c
	or	a, a
	jr	Z,00109$
	xor	a, a
	ld	(hl), a
	inc	hl
	ld	(hl), a
	inc	hl
	ld	(hl), #0x00
	inc	hl
	ld	(hl), #0xbf
	jr	00110$
00109$:
;src/main.c:43: else if (cpct_isKeyPressed(Key_CursorDown)  ) { *ay=0.5;  }
	push	hl
	ld	hl, #0x0400
	call	_cpct_isKeyPressed
	ld	a, l
	pop	hl
	or	a, a
	jr	Z,00110$
	xor	a, a
	ld	(hl), a
	inc	hl
	ld	(hl), a
	inc	hl
	ld	(hl), #0x00
	inc	hl
	ld	(hl), #0x3f
00110$:
;src/main.c:46: if      (cpct_isKeyPressed(Key_Q)) {
	ld	hl, #0x0808
	call	_cpct_isKeyPressed
	ld	a, l
	or	a, a
	jr	Z,00115$
;src/main.c:47: g_gravity += 0.01;
	ld	hl, #0x3c23
	push	hl
	ld	hl, #0xd70a
	push	hl
	ld	hl, (_g_gravity + 2)
	push	hl
	ld	hl, (_g_gravity)
	push	hl
	call	___fsadd
	pop	af
	pop	af
	pop	af
	pop	af
	ld	-1 (ix), d
	ld	-2 (ix), e
	ld	-3 (ix), h
	ld	-4 (ix), l
	ld	de, #_g_gravity
	ld	hl, #0
	add	hl, sp
	ld	bc, #4
	ldir
	jr	00116$
00115$:
;src/main.c:48: } else  if (cpct_isKeyPressed(Key_A)) {
	ld	hl, #0x2008
	call	_cpct_isKeyPressed
	ld	a, l
	or	a, a
	jr	Z,00117$
;src/main.c:49: g_gravity -= 0.01;
	ld	hl, #0x3c23
	push	hl
	ld	hl, #0xd70a
	push	hl
	ld	hl, (_g_gravity + 2)
	push	hl
	ld	hl, (_g_gravity)
	push	hl
	call	___fssub
	pop	af
	pop	af
	pop	af
	pop	af
	ld	-1 (ix), d
	ld	-2 (ix), e
	ld	-3 (ix), h
	ld	-4 (ix), l
	ld	de, #_g_gravity
	ld	hl, #0
	add	hl, sp
	ld	bc, #4
	ldir
	jr	00116$
;src/main.c:52: return;
	jr	00117$
00116$:
;src/main.c:56: strcpy(g_message.str, "Gravity:");
	ld	hl, #___str_0
	push	hl
	ld	hl, #(_g_message + 0x0002)
	push	hl
	call	_strcpy
	pop	af
	pop	af
;src/main.c:57: concatNum(&g_message.str[8], g_gravity*100);
	ld	hl, (_g_gravity + 2)
	push	hl
	ld	hl, (_g_gravity)
	push	hl
	ld	hl, #0x42c8
	push	hl
	ld	hl, #0x0000
	push	hl
	call	___fsmul
	pop	af
	pop	af
	pop	af
	pop	af
	push	de
	push	hl
	call	___fs2schar
	pop	af
	pop	af
	ld	b, l
	push	bc
	inc	sp
	ld	hl, #(_g_message + 0x000a)
	push	hl
	call	_concatNum
	pop	af
	inc	sp
;src/main.c:58: g_message.time  = 25;
	ld	hl, #(_g_message + 0x0016)
	ld	(hl), #0x19
00117$:
	ld	sp, ix
	pop	ix
	ret
_EFFECT_1:
	.dw #0x00f0
_EFFECT_2:
	.dw #0x0348
_EFFECT_3:
	.dw #0x07f8
___str_0:
	.ascii "Gravity:"
	.db 0x00
;src/main.c:61: void drawSpriteWithSinOffset(TEntity *logo, int frameCount, int sinStart) {
;	---------------------------------
; Function drawSpriteWithSinOffset
; ---------------------------------
_drawSpriteWithSinOffset::
	push	ix
	ld	ix,#0
	add	ix,sp
	ld	hl, #-24
	add	hl, sp
	ld	sp, hl
;src/main.c:64: int sliceHeight=logo->height/nbSlices;
	ld	c,4 (ix)
	ld	b,5 (ix)
	ld	hl, #0x0007
	add	hl,bc
	ld	-10 (ix), l
	ld	-9 (ix), h
	ld	e, (hl)
	ld	d, #0x00
	push	bc
	ld	hl, #0x0032
	push	hl
	push	de
	call	__divsint
	pop	af
	pop	af
	pop	bc
	ld	-16 (ix), l
	ld	-15 (ix), h
;src/main.c:65: int sprite_offset = logo->width*sliceHeight;
	ld	hl, #0x0006
	add	hl,bc
	ld	-14 (ix), l
	ld	-13 (ix), h
	ld	e, (hl)
	ld	d, #0x00
	push	bc
	ld	l,-16 (ix)
	ld	h,-15 (ix)
	push	hl
	push	de
	call	__mulint
	pop	af
	pop	af
	pop	bc
	ld	-18 (ix), l
	ld	-17 (ix), h
;src/main.c:68: int sinVal=0;
	ld	-12 (ix), #0x00
	ld	-11 (ix), #0x00
;src/main.c:71: sinIdx=(frameCount/2)%120;  
	ld	e,6 (ix)
	ld	d,7 (ix)
	bit	7, d
	jr	Z,00111$
	inc	de
00111$:
	sra	d
	rr	e
	push	bc
	ld	hl, #0x0078
	push	hl
	push	de
	call	__modsint
	pop	af
	pop	af
	pop	bc
	ld	-20 (ix), l
	ld	-19 (ix), h
;src/main.c:73: for (int i =0; i < nbSlices; i++) {
	ld	-5 (ix), c
	ld	-4 (ix), b
	ld	-7 (ix), c
	ld	-6 (ix), b
	ld	hl, #0x0000
	ex	(sp), hl
00107$:
	ld	a, -24 (ix)
	sub	a, #0x32
	ld	a, -23 (ix)
	rla
	ccf
	rra
	sbc	a, #0x80
	jp	NC, 00109$
;src/main.c:75: if (sinStart<=i) {
	ld	a, -24 (ix)
	sub	a, 8 (ix)
	ld	a, -23 (ix)
	sbc	a, 9 (ix)
	jp	PO, 00133$
	xor	a, #0x80
00133$:
	jp	M, 00102$
;src/main.c:76: sinVal=sin_table[sinIdx];
	ld	a, #<(_sin_table)
	add	a, -20 (ix)
	ld	e, a
	ld	a, #>(_sin_table)
	adc	a, -19 (ix)
	ld	d, a
	ld	a, (de)
	ld	-12 (ix), a
	ld	-11 (ix), #0x00
00102$:
;src/main.c:78: screenPtr = cpct_getScreenPtr(CPCT_VMEM_START, logo->x+sinVal, 2*logo->y + (i)*sliceHeight);
	ld	l,-5 (ix)
	ld	h,-4 (ix)
	ld	de, #0x0005
	add	hl, de
	ld	d, (hl)
	sla	d
	ld	e, -24 (ix)
	ld	h, -16 (ix)
	push	de
	push	bc
	ld	l, #0x00
	ld	d, l
	ld	b, #0x08
00134$:
	add	hl, hl
	jr	NC,00135$
	add	hl, de
00135$:
	djnz	00134$
	pop	bc
	pop	de
	ld	a, d
	add	a, l
	ld	d, a
	ld	l,-7 (ix)
	ld	h,-6 (ix)
	inc	hl
	inc	hl
	inc	hl
	inc	hl
	ld	e, (hl)
	ld	l, -12 (ix)
	ld	a, e
	add	a, l
	push	bc
	ld	e, a
	push	de
	ld	hl, #0xc000
	push	hl
	call	_cpct_getScreenPtr
	pop	bc
	ld	-22 (ix), l
	ld	-21 (ix), h
;src/main.c:79: cpct_drawSprite(logo->sprite+i*sprite_offset, screenPtr , logo->width, logo->height/nbSlices);
	ld	l,-10 (ix)
	ld	h,-9 (ix)
	ld	e, (hl)
	ld	d, #0x00
	push	bc
	ld	hl, #0x0032
	push	hl
	push	de
	call	__divsint
	pop	af
	pop	af
	pop	bc
	ld	-3 (ix), l
	ld	l,-14 (ix)
	ld	h,-13 (ix)
	ld	a, (hl)
	ld	-8 (ix), a
	ld	a, -22 (ix)
	ld	-2 (ix), a
	ld	a, -21 (ix)
	ld	-1 (ix), a
	ld	l, c
	ld	h, b
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	push	bc
	push	de
	ld	l,-18 (ix)
	ld	h,-17 (ix)
	push	hl
	ld	l,-24 (ix)
	ld	h,-23 (ix)
	push	hl
	call	__mulint
	pop	af
	pop	af
	pop	de
	pop	bc
	add	hl,de
	ex	de,hl
	push	bc
	ld	h, -3 (ix)
	ld	l, -8 (ix)
	push	hl
	ld	l,-2 (ix)
	ld	h,-1 (ix)
	push	hl
	push	de
	call	_cpct_drawSprite
	pop	bc
;src/main.c:81: if (i>=sinStart) {
	ld	a, -24 (ix)
	sub	a, 8 (ix)
	ld	a, -23 (ix)
	sbc	a, 9 (ix)
	jp	PO, 00136$
	xor	a, #0x80
00136$:
	jp	M, 00108$
;src/main.c:82: sinIdx=(sinIdx+1)%120;
	ld	e,-20 (ix)
	ld	d,-19 (ix)
	inc	de
	push	bc
	ld	hl, #0x0078
	push	hl
	push	de
	call	__modsint
	pop	af
	pop	af
	pop	bc
	ld	-20 (ix), l
	ld	-19 (ix), h
00108$:
;src/main.c:73: for (int i =0; i < nbSlices; i++) {
	inc	-24 (ix)
	jp	NZ,00107$
	inc	-23 (ix)
	jp	00107$
00109$:
	ld	sp, ix
	pop	ix
	ret
;src/main.c:88: void drawSpriteWithSinOffsetX(TEntity *logo, int frameCount) {
;	---------------------------------
; Function drawSpriteWithSinOffsetX
; ---------------------------------
_drawSpriteWithSinOffsetX::
	push	ix
	ld	ix,#0
	add	ix,sp
	ld	hl, #-23
	add	hl, sp
	ld	sp, hl
;src/main.c:91: int sliceHeight=logo->height/nbSlices;
	ld	e,4 (ix)
	ld	d,5 (ix)
	ld	hl, #0x0007
	add	hl,de
	ld	-13 (ix), l
	ld	-12 (ix), h
	ld	c, (hl)
	ld	b, #0x00
	push	de
	ld	hl, #0x0032
	push	hl
	push	bc
	call	__divsint
	pop	af
	pop	af
	pop	de
	ld	-19 (ix), l
	ld	-18 (ix), h
;src/main.c:92: int sprite_offset = logo->width*sliceHeight;
	ld	hl, #0x0006
	add	hl,de
	ld	-9 (ix), l
	ld	-8 (ix), h
	ld	c, (hl)
	ld	b, #0x00
	push	de
	ld	l,-19 (ix)
	ld	h,-18 (ix)
	push	hl
	push	bc
	call	__mulint
	pop	af
	pop	af
	pop	de
	ld	-15 (ix), l
	ld	-14 (ix), h
;src/main.c:98: sinIdx=(frameCount/2)%240;  
	ld	c,6 (ix)
	ld	b,7 (ix)
	bit	7, b
	jr	Z,00113$
	inc	bc
00113$:
	sra	b
	rr	c
	push	de
	ld	hl, #0x00f0
	push	hl
	push	bc
	call	__modsint
	pop	af
	pop	af
	pop	de
	ld	-17 (ix), l
	ld	-16 (ix), h
;src/main.c:99: for (int i =0; i < nbSlices; i++) {
	ld	-2 (ix), e
	ld	-1 (ix), d
	ld	-11 (ix), e
	ld	-10 (ix), d
	ld	hl, #0x0000
	ex	(sp), hl
00109$:
	ld	a, -23 (ix)
	sub	a, #0x32
	ld	a, -22 (ix)
	rla
	ccf
	rra
	sbc	a, #0x80
	jp	NC, 00111$
;src/main.c:101: if (sinIdx<120) {
	ld	a, -17 (ix)
	sub	a, #0x78
	ld	a, -16 (ix)
	rla
	ccf
	rra
	sbc	a, #0x80
	jr	NC,00105$
;src/main.c:102: sinVal = sin_table_2[0];
	ld	a, (#_sin_table_2 + 0)
	ld	-7 (ix), a
	ld	-6 (ix), #0x00
	jr	00106$
00105$:
;src/main.c:104: if (i%2==0) {
	push	de
	ld	hl, #0x0002
	push	hl
	ld	l,-23 (ix)
	ld	h,-22 (ix)
	push	hl
;src/main.c:105: sinVal = sin_table_2[sinIdx-120];
	call	__modsint
	pop	af
	pop	af
	pop	de
	ld	c, -17 (ix)
;src/main.c:104: if (i%2==0) {
	ld	a, h
	or	a,l
	jr	NZ,00102$
;src/main.c:105: sinVal = sin_table_2[sinIdx-120];
	ld	a, c
	add	a, #0x88
	ld	c, a
	rla
	sbc	a, a
	ld	b, a
	ld	hl, #_sin_table_2
	add	hl, bc
	ld	c, (hl)
	ld	-7 (ix), c
	ld	-6 (ix), #0x00
	jr	00106$
00102$:
;src/main.c:107: sinVal = sin_table_2[240-sinIdx];
	ld	a, #0xf0
	sub	a, c
	ld	c, a
	rla
	sbc	a, a
	ld	b, a
	ld	hl, #_sin_table_2
	add	hl, bc
	ld	c, (hl)
	ld	-7 (ix), c
	ld	-6 (ix), #0x00
00106$:
;src/main.c:111: screenPtr = cpct_getScreenPtr(CPCT_VMEM_START, logo->x+sinVal, 2*logo->y + (i)*sliceHeight);
	ld	l,-2 (ix)
	ld	h,-1 (ix)
	ld	bc, #0x0005
	add	hl, bc
	ld	c, (hl)
	sla	c
	ld	b, -23 (ix)
	ld	h, -19 (ix)
	push	de
	ld	e, b
	ld	l, #0x00
	ld	d, l
	ld	b, #0x08
00135$:
	add	hl, hl
	jr	NC,00136$
	add	hl, de
00136$:
	djnz	00135$
	pop	de
	ld	a, c
	add	a, l
	ld	b, a
	ld	l,-11 (ix)
	ld	h,-10 (ix)
	inc	hl
	inc	hl
	inc	hl
	inc	hl
	ld	c, (hl)
	ld	l, -7 (ix)
	ld	a, c
	add	a, l
	push	de
	push	bc
	inc	sp
	push	af
	inc	sp
	ld	hl, #0xc000
	push	hl
	call	_cpct_getScreenPtr
	pop	de
	ld	-21 (ix), l
	ld	-20 (ix), h
;src/main.c:112: cpct_drawSprite(logo->sprite+i*sprite_offset, screenPtr , logo->width, logo->height/nbSlices);
	ld	l,-13 (ix)
	ld	h,-12 (ix)
	ld	c, (hl)
	ld	b, #0x00
	push	de
	ld	hl, #0x0032
	push	hl
	push	bc
	call	__divsint
	pop	af
	pop	af
	pop	de
	ld	-7 (ix), l
	ld	l,-9 (ix)
	ld	h,-8 (ix)
	ld	a, (hl)
	ld	-3 (ix), a
	ld	a, -21 (ix)
	ld	-5 (ix), a
	ld	a, -20 (ix)
	ld	-4 (ix), a
	ld	l, e
	ld	h, d
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	push	bc
	push	de
	ld	l,-15 (ix)
	ld	h,-14 (ix)
	push	hl
	ld	l,-23 (ix)
	ld	h,-22 (ix)
	push	hl
	call	__mulint
	pop	af
	pop	af
	pop	de
	pop	bc
	add	hl,bc
	ld	c, l
	ld	b, h
	push	de
	ld	h, -7 (ix)
	ld	l, -3 (ix)
	push	hl
	ld	l,-5 (ix)
	ld	h,-4 (ix)
	push	hl
	push	bc
	call	_cpct_drawSprite
	pop	de
;src/main.c:113: sinIdx=(sinIdx+1)%240;
	ld	c,-17 (ix)
	ld	b,-16 (ix)
	inc	bc
	push	de
	ld	hl, #0x00f0
	push	hl
	push	bc
	call	__modsint
	pop	af
	pop	af
	pop	de
	ld	-17 (ix), l
	ld	-16 (ix), h
;src/main.c:99: for (int i =0; i < nbSlices; i++) {
	inc	-23 (ix)
	jp	NZ,00109$
	inc	-22 (ix)
	jp	00109$
00111$:
	ld	sp, ix
	pop	ix
	ret
;src/main.c:119: void main(void) {
;	---------------------------------
; Function main
; ---------------------------------
_main::
	push	ix
	ld	ix,#0
	add	ix,sp
	ld	hl, #-41
	add	hl, sp
	ld	sp, hl
;src/main.c:121: TEntity logo = {
	ld	hl, #0x0000
	add	hl, sp
	ld	bc, #_src_pic+0
	ld	(hl), c
	inc	hl
	ld	(hl), b
	ld	hl, #0x0000
	add	hl, sp
	ld	c, l
	ld	b, h
	ld	hl, #0x0002
	add	hl,bc
	ld	-7 (ix), l
	ld	-6 (ix), h
	ld	(hl), #0x00
	inc	hl
	ld	(hl), #0xc0
	ld	iy, #0x0004
	add	iy, bc
	ld	0 (iy), #0x00
	ld	hl, #0x0005
	add	hl,bc
	ex	de,hl
	xor	a, a
	ld	(de), a
	ld	hl, #0x0006
	add	hl,bc
	ld	-9 (ix), l
	ld	-8 (ix), h
	ld	(hl), #0x32
	ld	hl, #0x0007
	add	hl,bc
	ld	-2 (ix), l
	ld	-1 (ix), h
	ld	(hl), #0x64
	ld	hl, #0x0008
	add	hl, bc
	ld	(hl), #0x33
	inc	hl
	ld	(hl), #0x33
	inc	hl
	ld	(hl), #0x33
	inc	hl
	ld	(hl), #0x3f
	ld	hl, #0x000c
	add	hl, bc
	xor	a, a
	ld	(hl), a
	inc	hl
	ld	(hl), a
	inc	hl
	ld	(hl), #0x00
	inc	hl
	ld	(hl), #0xbf
	ld	hl, #0x0010
	add	hl, bc
	xor	a, a
	ld	(hl), a
	inc	hl
	ld	(hl), a
	inc	hl
	xor	a, a
	ld	(hl), a
	inc	hl
	ld	(hl), a
	ld	hl, #0x0014
	add	hl, bc
	xor	a, a
	ld	(hl), a
	inc	hl
	ld	(hl), a
	inc	hl
	xor	a, a
	ld	(hl), a
	inc	hl
	ld	(hl), a
	ld	hl, #0x0018
	add	hl, bc
	xor	a, a
	ld	(hl), a
	inc	hl
	ld	(hl), a
	inc	hl
	ld	(hl), #0x80
	inc	hl
	ld	(hl), #0x3f
	ld	hl, #0x001c
	add	hl, bc
	xor	a, a
	ld	(hl), a
	inc	hl
	ld	(hl), a
	inc	hl
	ld	(hl), #0x80
	inc	hl
	ld	(hl), #0x3f
;src/main.c:131: screenPtr=cpct_getScreenPtr(CPCT_VMEM_START, logo.x, 2*logo.y + logo.height+10 );
	ld	a, (de)
	add	a, a
	ld	e, a
	ld	l,-2 (ix)
	ld	h,-1 (ix)
	ld	l, (hl)
	ld	a, e
	add	a, l
	add	a, #0x0a
	ld	d, 0 (iy)
	push	bc
	push	af
	inc	sp
	push	de
	inc	sp
	ld	hl, #0xc000
	push	hl
	call	_cpct_getScreenPtr
	pop	bc
;src/main.c:134: g_message.videopos = CPCT_VMEM_START + 160*90;
	ld	hl, #0xf840
	ld	(_g_message), hl
;src/main.c:135: g_message.str[0]   = '\0';
	ld	hl, #(_g_message + 0x0002)
	ld	(hl), #0x00
;src/main.c:136: g_message.time     = 0;
	ld	hl, #(_g_message + 0x0016)
	ld	(hl), #0x00
;src/main.c:140: g_gravity = 0.0;
	ld	iy, #_g_gravity
	ld	0 (iy), #0x00
	ld	1 (iy), #0x00
	ld	2 (iy), #0x00
	ld	3 (iy), #0x00
;src/main.c:143: cpct_disableFirmware();
	push	bc
	call	_cpct_disableFirmware
	ld	hl, #0x0010
	push	hl
	ld	hl, #_og_palette
	push	hl
	call	_cpct_fw2hw
	pop	bc
;src/main.c:147: cpct_setBorder(og_palette[0]);   // Set the border
	ld	hl, #_og_palette + 0
	ld	d, (hl)
	push	bc
	ld	e, #0x10
	push	de
	call	_cpct_setPALColour
	ld	hl, #0x0010
	push	hl
	ld	hl, #_og_palette
	push	hl
	call	_cpct_setPalette
	ld	l, #0x00
	call	_cpct_setVideoMode
	pop	bc
;src/main.c:156: while(1) {
	ld	-4 (ix), #0x32
	ld	-3 (ix), #0x00
00124$:
;src/main.c:161: updateEntities(&logo, ax, ay);
	ld	e, c
	ld	d, b
	push	bc
	ld	hl, #0x0000
	push	hl
	ld	hl, #0x0000
	push	hl
	ld	hl, #0x0000
	push	hl
	ld	hl, #0x0000
	push	hl
	push	de
	call	_updateEntities
	ld	hl, #10
	add	hl, sp
	ld	sp, hl
	pop	bc
;src/main.c:164: if (frameCount==0) {
	ld	iy, #_frameCount
	ld	a, 1 (iy)
	or	a,0 (iy)
	jp	Z, 00122$
;src/main.c:180: else if (frameCount < EFFECT_1) {
	ld	de, (_EFFECT_1)
	ld	a, 0 (iy)
	sub	a, e
	ld	a, 1 (iy)
	sbc	a, d
	jp	PO, 00164$
	xor	a, #0x80
00164$:
	jp	P, 00118$
;src/main.c:181: cpct_drawSprite(logo.sprite, logo.videopos, logo.width, logo.height);
	ld	l,-2 (ix)
	ld	h,-1 (ix)
	ld	a, (hl)
	ld	l,-9 (ix)
	ld	h,-8 (ix)
	push	af
	ld	a, (hl)
	ld	-5 (ix), a
	pop	af
	ld	l,-7 (ix)
	ld	h,-6 (ix)
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	ld	l, c
	ld	h, b
	push	af
	ld	a, (hl)
	inc	hl
	ld	h, (hl)
	ld	l, a
	pop	af
	push	hl
	pop	iy
	push	bc
	push	af
	inc	sp
	ld	a, -5 (ix)
	push	af
	inc	sp
	push	de
	push	iy
	call	_cpct_drawSprite
	pop	bc
	jp	00122$
00118$:
;src/main.c:183: } else if (frameCount == EFFECT_1) {
	ld	iy, #_frameCount
	ld	a, 0 (iy)
	sub	a, e
	jr	NZ,00115$
	ld	a, 1 (iy)
	sub	a, d
	jr	NZ,00115$
;src/main.c:184: cpct_clearScreen(0x00);
	push	bc
	ld	hl, #0x4000
	push	hl
	xor	a, a
	push	af
	inc	sp
	ld	h, #0xc0
	push	hl
	call	_cpct_memset
	pop	bc
	jp	00122$
00115$:
;src/main.c:186: else if (frameCount < EFFECT_2) {
	ld	de, (_EFFECT_2)
	ld	iy, #_frameCount
	ld	a, 0 (iy)
	sub	a, e
	ld	a, 1 (iy)
	sbc	a, d
	jp	PO, 00167$
	xor	a, #0x80
00167$:
	jp	P, 00112$
;src/main.c:187: drawSpriteWithSinOffset(&logo, frameCount, sinStart);
	ld	e, c
	ld	d, b
	push	bc
	ld	l,-4 (ix)
	ld	h,-3 (ix)
	push	hl
	ld	hl, (_frameCount)
	push	hl
	push	de
	call	_drawSpriteWithSinOffset
	ld	hl, #6
	add	hl, sp
	ld	sp, hl
	pop	bc
;src/main.c:188: if (sinStart>0) {
	xor	a, a
	cp	a, -4 (ix)
	sbc	a, -3 (ix)
	jp	PO, 00168$
	xor	a, #0x80
00168$:
	jp	P, 00102$
;src/main.c:189: sinStart--;
	ld	l,-4 (ix)
	ld	h,-3 (ix)
	dec	hl
	ld	-4 (ix), l
	ld	-3 (ix), h
00102$:
;src/main.c:191: if (sinStart==5) {
	ld	a, -4 (ix)
	sub	a, #0x05
	or	a, -3 (ix)
	jr	NZ,00122$
;src/main.c:192: cpct_clearScreen(0x00);
	push	bc
	ld	hl, #0x4000
	push	hl
	xor	a, a
	push	af
	inc	sp
	ld	h, #0xc0
	push	hl
	call	_cpct_memset
	pop	bc
	jr	00122$
00112$:
;src/main.c:195: else if (frameCount == EFFECT_2) {
	ld	iy, #_frameCount
	ld	a, 0 (iy)
	sub	a, e
	jr	NZ,00109$
	ld	a, 1 (iy)
	sub	a, d
	jr	NZ,00109$
;src/main.c:196: cpct_clearScreen(0x00);
	push	bc
	ld	hl, #0x4000
	push	hl
	xor	a, a
	push	af
	inc	sp
	ld	h, #0xc0
	push	hl
	call	_cpct_memset
	pop	bc
	jr	00122$
00109$:
;src/main.c:198: else if (frameCount < EFFECT_3) {
	ld	de, (_EFFECT_3)
	ld	iy, #_frameCount
	ld	a, 0 (iy)
	sub	a, e
	ld	a, 1 (iy)
	sbc	a, d
	jp	PO, 00173$
	xor	a, #0x80
00173$:
	jp	P, 00106$
;src/main.c:200: drawSpriteWithSinOffsetX(&logo, frameCount);
	ld	e, c
	ld	d, b
	push	bc
	ld	hl, (_frameCount)
	push	hl
	push	de
	call	_drawSpriteWithSinOffsetX
	pop	af
	pop	af
	pop	bc
	jr	00122$
00106$:
;src/main.c:203: cpct_clearScreen(0x00);
	push	bc
	ld	hl, #0x4000
	push	hl
	xor	a, a
	push	af
	inc	sp
	ld	h, #0xc0
	push	hl
	call	_cpct_memset
	pop	bc
;src/main.c:204: frameCount=0;
	ld	hl, #0x0000
	ld	(_frameCount), hl
00122$:
;src/main.c:207: frameCount++;
	ld	iy, #_frameCount
	inc	0 (iy)
	jp	NZ,00124$
	inc	1 (iy)
	jp	00124$
	.area _CODE
	.area _INITIALIZER
__xinit__frameCount:
	.dw #0x0000
	.area _CABS (ABS)
