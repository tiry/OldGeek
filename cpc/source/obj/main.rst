                              1 ;--------------------------------------------------------
                              2 ; File Created by SDCC : free open source ANSI-C Compiler
                              3 ; Version 3.6.8 #9946 (Linux)
                              4 ;--------------------------------------------------------
                              5 	.module main
                              6 	.optsdcc -mz80
                              7 	
                              8 ;--------------------------------------------------------
                              9 ; Public variables in this module
                             10 ;--------------------------------------------------------
                             11 	.globl _main
                             12 	.globl _drawSpriteWithSinOffsetX
                             13 	.globl _drawSpriteWithSinOffset
                             14 	.globl _checkUserInput
                             15 	.globl _strcpy
                             16 	.globl _concatNum
                             17 	.globl _updateEntities
                             18 	.globl _cpct_getScreenPtr
                             19 	.globl _cpct_setPALColour
                             20 	.globl _cpct_setPalette
                             21 	.globl _cpct_fw2hw
                             22 	.globl _cpct_setVideoMode
                             23 	.globl _cpct_drawSprite
                             24 	.globl _cpct_isKeyPressed
                             25 	.globl _cpct_scanKeyboard_f
                             26 	.globl _cpct_memset
                             27 	.globl _cpct_disableFirmware
                             28 	.globl _frameCount
                             29 	.globl _EFFECT_3
                             30 	.globl _EFFECT_2
                             31 	.globl _EFFECT_1
                             32 ;--------------------------------------------------------
                             33 ; special function registers
                             34 ;--------------------------------------------------------
                             35 ;--------------------------------------------------------
                             36 ; ram data
                             37 ;--------------------------------------------------------
                             38 	.area _DATA
                             39 ;--------------------------------------------------------
                             40 ; ram data
                             41 ;--------------------------------------------------------
                             42 	.area _INITIALIZED
   672A                      43 _frameCount::
   672A                      44 	.ds 2
                             45 ;--------------------------------------------------------
                             46 ; absolute external ram data
                             47 ;--------------------------------------------------------
                             48 	.area _DABS (ABS)
                             49 ;--------------------------------------------------------
                             50 ; global & static initialisations
                             51 ;--------------------------------------------------------
                             52 	.area _HOME
                             53 	.area _GSINIT
                             54 	.area _GSFINAL
                             55 	.area _GSINIT
                             56 ;--------------------------------------------------------
                             57 ; Home
                             58 ;--------------------------------------------------------
                             59 	.area _HOME
                             60 	.area _HOME
                             61 ;--------------------------------------------------------
                             62 ; code
                             63 ;--------------------------------------------------------
                             64 	.area _CODE
                             65 ;src/main.c:34: void checkUserInput (f32 *ax, f32 *ay) {
                             66 ;	---------------------------------
                             67 ; Function checkUserInput
                             68 ; ---------------------------------
   4000                      69 _checkUserInput::
   4000 DD E5         [15]   70 	push	ix
   4002 DD 21 00 00   [14]   71 	ld	ix,#0
   4006 DD 39         [15]   72 	add	ix,sp
   4008 F5            [11]   73 	push	af
   4009 F5            [11]   74 	push	af
                             75 ;src/main.c:36: cpct_scanKeyboard_f();
   400A CD DB 63      [17]   76 	call	_cpct_scanKeyboard_f
                             77 ;src/main.c:40: if      (cpct_isKeyPressed(Key_CursorRight) ) { *ax=0.5;  }
   400D 21 00 02      [10]   78 	ld	hl, #0x0200
   4010 CD CF 63      [17]   79 	call	_cpct_isKeyPressed
   4013 4D            [ 4]   80 	ld	c, l
   4014 DD 6E 04      [19]   81 	ld	l,4 (ix)
   4017 DD 66 05      [19]   82 	ld	h,5 (ix)
   401A 79            [ 4]   83 	ld	a, c
   401B B7            [ 4]   84 	or	a, a
   401C 28 0C         [12]   85 	jr	Z,00104$
   401E AF            [ 4]   86 	xor	a, a
   401F 77            [ 7]   87 	ld	(hl), a
   4020 23            [ 6]   88 	inc	hl
   4021 77            [ 7]   89 	ld	(hl), a
   4022 23            [ 6]   90 	inc	hl
   4023 36 00         [10]   91 	ld	(hl), #0x00
   4025 23            [ 6]   92 	inc	hl
   4026 36 3F         [10]   93 	ld	(hl), #0x3f
   4028 18 16         [12]   94 	jr	00105$
   402A                      95 00104$:
                             96 ;src/main.c:41: else if (cpct_isKeyPressed(Key_CursorLeft)  ) { *ax=-0.5; }
   402A E5            [11]   97 	push	hl
   402B 21 01 01      [10]   98 	ld	hl, #0x0101
   402E CD CF 63      [17]   99 	call	_cpct_isKeyPressed
   4031 7D            [ 4]  100 	ld	a, l
   4032 E1            [10]  101 	pop	hl
   4033 B7            [ 4]  102 	or	a, a
   4034 28 0A         [12]  103 	jr	Z,00105$
   4036 AF            [ 4]  104 	xor	a, a
   4037 77            [ 7]  105 	ld	(hl), a
   4038 23            [ 6]  106 	inc	hl
   4039 77            [ 7]  107 	ld	(hl), a
   403A 23            [ 6]  108 	inc	hl
   403B 36 00         [10]  109 	ld	(hl), #0x00
   403D 23            [ 6]  110 	inc	hl
   403E 36 BF         [10]  111 	ld	(hl), #0xbf
   4040                     112 00105$:
                            113 ;src/main.c:42: if      (cpct_isKeyPressed(Key_CursorUp)    ) { *ay=-0.5; }
   4040 21 00 01      [10]  114 	ld	hl, #0x0100
   4043 CD CF 63      [17]  115 	call	_cpct_isKeyPressed
   4046 4D            [ 4]  116 	ld	c, l
   4047 DD 6E 06      [19]  117 	ld	l,6 (ix)
   404A DD 66 07      [19]  118 	ld	h,7 (ix)
   404D 79            [ 4]  119 	ld	a, c
   404E B7            [ 4]  120 	or	a, a
   404F 28 0C         [12]  121 	jr	Z,00109$
   4051 AF            [ 4]  122 	xor	a, a
   4052 77            [ 7]  123 	ld	(hl), a
   4053 23            [ 6]  124 	inc	hl
   4054 77            [ 7]  125 	ld	(hl), a
   4055 23            [ 6]  126 	inc	hl
   4056 36 00         [10]  127 	ld	(hl), #0x00
   4058 23            [ 6]  128 	inc	hl
   4059 36 BF         [10]  129 	ld	(hl), #0xbf
   405B 18 16         [12]  130 	jr	00110$
   405D                     131 00109$:
                            132 ;src/main.c:43: else if (cpct_isKeyPressed(Key_CursorDown)  ) { *ay=0.5;  }
   405D E5            [11]  133 	push	hl
   405E 21 00 04      [10]  134 	ld	hl, #0x0400
   4061 CD CF 63      [17]  135 	call	_cpct_isKeyPressed
   4064 7D            [ 4]  136 	ld	a, l
   4065 E1            [10]  137 	pop	hl
   4066 B7            [ 4]  138 	or	a, a
   4067 28 0A         [12]  139 	jr	Z,00110$
   4069 AF            [ 4]  140 	xor	a, a
   406A 77            [ 7]  141 	ld	(hl), a
   406B 23            [ 6]  142 	inc	hl
   406C 77            [ 7]  143 	ld	(hl), a
   406D 23            [ 6]  144 	inc	hl
   406E 36 00         [10]  145 	ld	(hl), #0x00
   4070 23            [ 6]  146 	inc	hl
   4071 36 3F         [10]  147 	ld	(hl), #0x3f
   4073                     148 00110$:
                            149 ;src/main.c:46: if      (cpct_isKeyPressed(Key_Q)) {
   4073 21 08 08      [10]  150 	ld	hl, #0x0808
   4076 CD CF 63      [17]  151 	call	_cpct_isKeyPressed
   4079 7D            [ 4]  152 	ld	a, l
   407A B7            [ 4]  153 	or	a, a
   407B 28 31         [12]  154 	jr	Z,00115$
                            155 ;src/main.c:47: g_gravity += 0.01;
   407D 21 23 3C      [10]  156 	ld	hl, #0x3c23
   4080 E5            [11]  157 	push	hl
   4081 21 0A D7      [10]  158 	ld	hl, #0xd70a
   4084 E5            [11]  159 	push	hl
   4085 2A 28 67      [16]  160 	ld	hl, (_g_gravity + 2)
   4088 E5            [11]  161 	push	hl
   4089 2A 26 67      [16]  162 	ld	hl, (_g_gravity)
   408C E5            [11]  163 	push	hl
   408D CD BC 6C      [17]  164 	call	___fsadd
   4090 F1            [10]  165 	pop	af
   4091 F1            [10]  166 	pop	af
   4092 F1            [10]  167 	pop	af
   4093 F1            [10]  168 	pop	af
   4094 DD 72 FF      [19]  169 	ld	-1 (ix), d
   4097 DD 73 FE      [19]  170 	ld	-2 (ix), e
   409A DD 74 FD      [19]  171 	ld	-3 (ix), h
   409D DD 75 FC      [19]  172 	ld	-4 (ix), l
   40A0 11 26 67      [10]  173 	ld	de, #_g_gravity
   40A3 21 00 00      [10]  174 	ld	hl, #0
   40A6 39            [11]  175 	add	hl, sp
   40A7 01 04 00      [10]  176 	ld	bc, #4
   40AA ED B0         [21]  177 	ldir
   40AC 18 3D         [12]  178 	jr	00116$
   40AE                     179 00115$:
                            180 ;src/main.c:48: } else  if (cpct_isKeyPressed(Key_A)) {
   40AE 21 08 20      [10]  181 	ld	hl, #0x2008
   40B1 CD CF 63      [17]  182 	call	_cpct_isKeyPressed
   40B4 7D            [ 4]  183 	ld	a, l
   40B5 B7            [ 4]  184 	or	a, a
   40B6 28 6F         [12]  185 	jr	Z,00117$
                            186 ;src/main.c:49: g_gravity -= 0.01;
   40B8 21 23 3C      [10]  187 	ld	hl, #0x3c23
   40BB E5            [11]  188 	push	hl
   40BC 21 0A D7      [10]  189 	ld	hl, #0xd70a
   40BF E5            [11]  190 	push	hl
   40C0 2A 28 67      [16]  191 	ld	hl, (_g_gravity + 2)
   40C3 E5            [11]  192 	push	hl
   40C4 2A 26 67      [16]  193 	ld	hl, (_g_gravity)
   40C7 E5            [11]  194 	push	hl
   40C8 CD 2C 67      [17]  195 	call	___fssub
   40CB F1            [10]  196 	pop	af
   40CC F1            [10]  197 	pop	af
   40CD F1            [10]  198 	pop	af
   40CE F1            [10]  199 	pop	af
   40CF DD 72 FF      [19]  200 	ld	-1 (ix), d
   40D2 DD 73 FE      [19]  201 	ld	-2 (ix), e
   40D5 DD 74 FD      [19]  202 	ld	-3 (ix), h
   40D8 DD 75 FC      [19]  203 	ld	-4 (ix), l
   40DB 11 26 67      [10]  204 	ld	de, #_g_gravity
   40DE 21 00 00      [10]  205 	ld	hl, #0
   40E1 39            [11]  206 	add	hl, sp
   40E2 01 04 00      [10]  207 	ld	bc, #4
   40E5 ED B0         [21]  208 	ldir
   40E7 18 02         [12]  209 	jr	00116$
                            210 ;src/main.c:52: return;
   40E9 18 3C         [12]  211 	jr	00117$
   40EB                     212 00116$:
                            213 ;src/main.c:56: strcpy(g_message.str, "Gravity:");
   40EB 21 32 41      [10]  214 	ld	hl, #___str_0
   40EE E5            [11]  215 	push	hl
   40EF 21 11 67      [10]  216 	ld	hl, #(_g_message + 0x0002)
   40F2 E5            [11]  217 	push	hl
   40F3 CD 93 47      [17]  218 	call	_strcpy
   40F6 F1            [10]  219 	pop	af
   40F7 F1            [10]  220 	pop	af
                            221 ;src/main.c:57: concatNum(&g_message.str[8], g_gravity*100);
   40F8 2A 28 67      [16]  222 	ld	hl, (_g_gravity + 2)
   40FB E5            [11]  223 	push	hl
   40FC 2A 26 67      [16]  224 	ld	hl, (_g_gravity)
   40FF E5            [11]  225 	push	hl
   4100 21 C8 42      [10]  226 	ld	hl, #0x42c8
   4103 E5            [11]  227 	push	hl
   4104 21 00 00      [10]  228 	ld	hl, #0x0000
   4107 E5            [11]  229 	push	hl
   4108 CD 61 67      [17]  230 	call	___fsmul
   410B F1            [10]  231 	pop	af
   410C F1            [10]  232 	pop	af
   410D F1            [10]  233 	pop	af
   410E F1            [10]  234 	pop	af
   410F D5            [11]  235 	push	de
   4110 E5            [11]  236 	push	hl
   4111 CD 85 70      [17]  237 	call	___fs2schar
   4114 F1            [10]  238 	pop	af
   4115 F1            [10]  239 	pop	af
   4116 45            [ 4]  240 	ld	b, l
   4117 C5            [11]  241 	push	bc
   4118 33            [ 6]  242 	inc	sp
   4119 21 19 67      [10]  243 	ld	hl, #(_g_message + 0x000a)
   411C E5            [11]  244 	push	hl
   411D CD A9 47      [17]  245 	call	_concatNum
   4120 F1            [10]  246 	pop	af
   4121 33            [ 6]  247 	inc	sp
                            248 ;src/main.c:58: g_message.time  = 25;
   4122 21 25 67      [10]  249 	ld	hl, #(_g_message + 0x0016)
   4125 36 19         [10]  250 	ld	(hl), #0x19
   4127                     251 00117$:
   4127 DD F9         [10]  252 	ld	sp, ix
   4129 DD E1         [14]  253 	pop	ix
   412B C9            [10]  254 	ret
   412C                     255 _EFFECT_1:
   412C F0 00               256 	.dw #0x00f0
   412E                     257 _EFFECT_2:
   412E 48 03               258 	.dw #0x0348
   4130                     259 _EFFECT_3:
   4130 F8 07               260 	.dw #0x07f8
   4132                     261 ___str_0:
   4132 47 72 61 76 69 74   262 	.ascii "Gravity:"
        79 3A
   413A 00                  263 	.db 0x00
                            264 ;src/main.c:61: void drawSpriteWithSinOffset(TEntity *logo, int frameCount, int sinStart) {
                            265 ;	---------------------------------
                            266 ; Function drawSpriteWithSinOffset
                            267 ; ---------------------------------
   413B                     268 _drawSpriteWithSinOffset::
   413B DD E5         [15]  269 	push	ix
   413D DD 21 00 00   [14]  270 	ld	ix,#0
   4141 DD 39         [15]  271 	add	ix,sp
   4143 21 E8 FF      [10]  272 	ld	hl, #-24
   4146 39            [11]  273 	add	hl, sp
   4147 F9            [ 6]  274 	ld	sp, hl
                            275 ;src/main.c:64: int sliceHeight=logo->height/nbSlices;
   4148 DD 4E 04      [19]  276 	ld	c,4 (ix)
   414B DD 46 05      [19]  277 	ld	b,5 (ix)
   414E 21 07 00      [10]  278 	ld	hl, #0x0007
   4151 09            [11]  279 	add	hl,bc
   4152 DD 75 F6      [19]  280 	ld	-10 (ix), l
   4155 DD 74 F7      [19]  281 	ld	-9 (ix), h
   4158 5E            [ 7]  282 	ld	e, (hl)
   4159 16 00         [ 7]  283 	ld	d, #0x00
   415B C5            [11]  284 	push	bc
   415C 21 32 00      [10]  285 	ld	hl, #0x0032
   415F E5            [11]  286 	push	hl
   4160 D5            [11]  287 	push	de
   4161 CD C7 66      [17]  288 	call	__divsint
   4164 F1            [10]  289 	pop	af
   4165 F1            [10]  290 	pop	af
   4166 C1            [10]  291 	pop	bc
   4167 DD 75 F0      [19]  292 	ld	-16 (ix), l
   416A DD 74 F1      [19]  293 	ld	-15 (ix), h
                            294 ;src/main.c:65: int sprite_offset = logo->width*sliceHeight;
   416D 21 06 00      [10]  295 	ld	hl, #0x0006
   4170 09            [11]  296 	add	hl,bc
   4171 DD 75 F2      [19]  297 	ld	-14 (ix), l
   4174 DD 74 F3      [19]  298 	ld	-13 (ix), h
   4177 5E            [ 7]  299 	ld	e, (hl)
   4178 16 00         [ 7]  300 	ld	d, #0x00
   417A C5            [11]  301 	push	bc
   417B DD 6E F0      [19]  302 	ld	l,-16 (ix)
   417E DD 66 F1      [19]  303 	ld	h,-15 (ix)
   4181 E5            [11]  304 	push	hl
   4182 D5            [11]  305 	push	de
   4183 CD 1C 66      [17]  306 	call	__mulint
   4186 F1            [10]  307 	pop	af
   4187 F1            [10]  308 	pop	af
   4188 C1            [10]  309 	pop	bc
   4189 DD 75 EE      [19]  310 	ld	-18 (ix), l
   418C DD 74 EF      [19]  311 	ld	-17 (ix), h
                            312 ;src/main.c:68: int sinVal=0;
   418F DD 36 F4 00   [19]  313 	ld	-12 (ix), #0x00
   4193 DD 36 F5 00   [19]  314 	ld	-11 (ix), #0x00
                            315 ;src/main.c:71: sinIdx=(frameCount/2)%120;  
   4197 DD 5E 06      [19]  316 	ld	e,6 (ix)
   419A DD 56 07      [19]  317 	ld	d,7 (ix)
   419D CB 7A         [ 8]  318 	bit	7, d
   419F 28 01         [12]  319 	jr	Z,00111$
   41A1 13            [ 6]  320 	inc	de
   41A2                     321 00111$:
   41A2 CB 2A         [ 8]  322 	sra	d
   41A4 CB 1B         [ 8]  323 	rr	e
   41A6 C5            [11]  324 	push	bc
   41A7 21 78 00      [10]  325 	ld	hl, #0x0078
   41AA E5            [11]  326 	push	hl
   41AB D5            [11]  327 	push	de
   41AC CD 9A 66      [17]  328 	call	__modsint
   41AF F1            [10]  329 	pop	af
   41B0 F1            [10]  330 	pop	af
   41B1 C1            [10]  331 	pop	bc
   41B2 DD 75 EC      [19]  332 	ld	-20 (ix), l
   41B5 DD 74 ED      [19]  333 	ld	-19 (ix), h
                            334 ;src/main.c:73: for (int i =0; i < nbSlices; i++) {
   41B8 DD 71 FB      [19]  335 	ld	-5 (ix), c
   41BB DD 70 FC      [19]  336 	ld	-4 (ix), b
   41BE DD 71 F9      [19]  337 	ld	-7 (ix), c
   41C1 DD 70 FA      [19]  338 	ld	-6 (ix), b
   41C4 21 00 00      [10]  339 	ld	hl, #0x0000
   41C7 E3            [19]  340 	ex	(sp), hl
   41C8                     341 00107$:
   41C8 DD 7E E8      [19]  342 	ld	a, -24 (ix)
   41CB D6 32         [ 7]  343 	sub	a, #0x32
   41CD DD 7E E9      [19]  344 	ld	a, -23 (ix)
   41D0 17            [ 4]  345 	rla
   41D1 3F            [ 4]  346 	ccf
   41D2 1F            [ 4]  347 	rra
   41D3 DE 80         [ 7]  348 	sbc	a, #0x80
   41D5 D2 DF 42      [10]  349 	jp	NC, 00109$
                            350 ;src/main.c:75: if (sinStart<=i) {
   41D8 DD 7E E8      [19]  351 	ld	a, -24 (ix)
   41DB DD 96 08      [19]  352 	sub	a, 8 (ix)
   41DE DD 7E E9      [19]  353 	ld	a, -23 (ix)
   41E1 DD 9E 09      [19]  354 	sbc	a, 9 (ix)
   41E4 E2 E9 41      [10]  355 	jp	PO, 00133$
   41E7 EE 80         [ 7]  356 	xor	a, #0x80
   41E9                     357 00133$:
   41E9 FA 00 42      [10]  358 	jp	M, 00102$
                            359 ;src/main.c:76: sinVal=sin_table[sinIdx];
   41EC 3E 40         [ 7]  360 	ld	a, #<(_sin_table)
   41EE DD 86 EC      [19]  361 	add	a, -20 (ix)
   41F1 5F            [ 4]  362 	ld	e, a
   41F2 3E 63         [ 7]  363 	ld	a, #>(_sin_table)
   41F4 DD 8E ED      [19]  364 	adc	a, -19 (ix)
   41F7 57            [ 4]  365 	ld	d, a
   41F8 1A            [ 7]  366 	ld	a, (de)
   41F9 DD 77 F4      [19]  367 	ld	-12 (ix), a
   41FC DD 36 F5 00   [19]  368 	ld	-11 (ix), #0x00
   4200                     369 00102$:
                            370 ;src/main.c:78: screenPtr = cpct_getScreenPtr(CPCT_VMEM_START, logo->x+sinVal, 2*logo->y + (i)*sliceHeight);
   4200 DD 6E FB      [19]  371 	ld	l,-5 (ix)
   4203 DD 66 FC      [19]  372 	ld	h,-4 (ix)
   4206 11 05 00      [10]  373 	ld	de, #0x0005
   4209 19            [11]  374 	add	hl, de
   420A 56            [ 7]  375 	ld	d, (hl)
   420B CB 22         [ 8]  376 	sla	d
   420D DD 5E E8      [19]  377 	ld	e, -24 (ix)
   4210 DD 66 F0      [19]  378 	ld	h, -16 (ix)
   4213 D5            [11]  379 	push	de
   4214 C5            [11]  380 	push	bc
   4215 2E 00         [ 7]  381 	ld	l, #0x00
   4217 55            [ 4]  382 	ld	d, l
   4218 06 08         [ 7]  383 	ld	b, #0x08
   421A                     384 00134$:
   421A 29            [11]  385 	add	hl, hl
   421B 30 01         [12]  386 	jr	NC,00135$
   421D 19            [11]  387 	add	hl, de
   421E                     388 00135$:
   421E 10 FA         [13]  389 	djnz	00134$
   4220 C1            [10]  390 	pop	bc
   4221 D1            [10]  391 	pop	de
   4222 7A            [ 4]  392 	ld	a, d
   4223 85            [ 4]  393 	add	a, l
   4224 57            [ 4]  394 	ld	d, a
   4225 DD 6E F9      [19]  395 	ld	l,-7 (ix)
   4228 DD 66 FA      [19]  396 	ld	h,-6 (ix)
   422B 23            [ 6]  397 	inc	hl
   422C 23            [ 6]  398 	inc	hl
   422D 23            [ 6]  399 	inc	hl
   422E 23            [ 6]  400 	inc	hl
   422F 5E            [ 7]  401 	ld	e, (hl)
   4230 DD 6E F4      [19]  402 	ld	l, -12 (ix)
   4233 7B            [ 4]  403 	ld	a, e
   4234 85            [ 4]  404 	add	a, l
   4235 C5            [11]  405 	push	bc
   4236 5F            [ 4]  406 	ld	e, a
   4237 D5            [11]  407 	push	de
   4238 21 00 C0      [10]  408 	ld	hl, #0xc000
   423B E5            [11]  409 	push	hl
   423C CD A7 66      [17]  410 	call	_cpct_getScreenPtr
   423F C1            [10]  411 	pop	bc
   4240 DD 75 EA      [19]  412 	ld	-22 (ix), l
   4243 DD 74 EB      [19]  413 	ld	-21 (ix), h
                            414 ;src/main.c:79: cpct_drawSprite(logo->sprite+i*sprite_offset, screenPtr , logo->width, logo->height/nbSlices);
   4246 DD 6E F6      [19]  415 	ld	l,-10 (ix)
   4249 DD 66 F7      [19]  416 	ld	h,-9 (ix)
   424C 5E            [ 7]  417 	ld	e, (hl)
   424D 16 00         [ 7]  418 	ld	d, #0x00
   424F C5            [11]  419 	push	bc
   4250 21 32 00      [10]  420 	ld	hl, #0x0032
   4253 E5            [11]  421 	push	hl
   4254 D5            [11]  422 	push	de
   4255 CD C7 66      [17]  423 	call	__divsint
   4258 F1            [10]  424 	pop	af
   4259 F1            [10]  425 	pop	af
   425A C1            [10]  426 	pop	bc
   425B DD 75 FD      [19]  427 	ld	-3 (ix), l
   425E DD 6E F2      [19]  428 	ld	l,-14 (ix)
   4261 DD 66 F3      [19]  429 	ld	h,-13 (ix)
   4264 7E            [ 7]  430 	ld	a, (hl)
   4265 DD 77 F8      [19]  431 	ld	-8 (ix), a
   4268 DD 7E EA      [19]  432 	ld	a, -22 (ix)
   426B DD 77 FE      [19]  433 	ld	-2 (ix), a
   426E DD 7E EB      [19]  434 	ld	a, -21 (ix)
   4271 DD 77 FF      [19]  435 	ld	-1 (ix), a
   4274 69            [ 4]  436 	ld	l, c
   4275 60            [ 4]  437 	ld	h, b
   4276 5E            [ 7]  438 	ld	e, (hl)
   4277 23            [ 6]  439 	inc	hl
   4278 56            [ 7]  440 	ld	d, (hl)
   4279 C5            [11]  441 	push	bc
   427A D5            [11]  442 	push	de
   427B DD 6E EE      [19]  443 	ld	l,-18 (ix)
   427E DD 66 EF      [19]  444 	ld	h,-17 (ix)
   4281 E5            [11]  445 	push	hl
   4282 DD 6E E8      [19]  446 	ld	l,-24 (ix)
   4285 DD 66 E9      [19]  447 	ld	h,-23 (ix)
   4288 E5            [11]  448 	push	hl
   4289 CD 1C 66      [17]  449 	call	__mulint
   428C F1            [10]  450 	pop	af
   428D F1            [10]  451 	pop	af
   428E D1            [10]  452 	pop	de
   428F C1            [10]  453 	pop	bc
   4290 19            [11]  454 	add	hl,de
   4291 EB            [ 4]  455 	ex	de,hl
   4292 C5            [11]  456 	push	bc
   4293 DD 66 FD      [19]  457 	ld	h, -3 (ix)
   4296 DD 6E F8      [19]  458 	ld	l, -8 (ix)
   4299 E5            [11]  459 	push	hl
   429A DD 6E FE      [19]  460 	ld	l,-2 (ix)
   429D DD 66 FF      [19]  461 	ld	h,-1 (ix)
   42A0 E5            [11]  462 	push	hl
   42A1 D5            [11]  463 	push	de
   42A2 CD 75 64      [17]  464 	call	_cpct_drawSprite
   42A5 C1            [10]  465 	pop	bc
                            466 ;src/main.c:81: if (i>=sinStart) {
   42A6 DD 7E E8      [19]  467 	ld	a, -24 (ix)
   42A9 DD 96 08      [19]  468 	sub	a, 8 (ix)
   42AC DD 7E E9      [19]  469 	ld	a, -23 (ix)
   42AF DD 9E 09      [19]  470 	sbc	a, 9 (ix)
   42B2 E2 B7 42      [10]  471 	jp	PO, 00136$
   42B5 EE 80         [ 7]  472 	xor	a, #0x80
   42B7                     473 00136$:
   42B7 FA D3 42      [10]  474 	jp	M, 00108$
                            475 ;src/main.c:82: sinIdx=(sinIdx+1)%120;
   42BA DD 5E EC      [19]  476 	ld	e,-20 (ix)
   42BD DD 56 ED      [19]  477 	ld	d,-19 (ix)
   42C0 13            [ 6]  478 	inc	de
   42C1 C5            [11]  479 	push	bc
   42C2 21 78 00      [10]  480 	ld	hl, #0x0078
   42C5 E5            [11]  481 	push	hl
   42C6 D5            [11]  482 	push	de
   42C7 CD 9A 66      [17]  483 	call	__modsint
   42CA F1            [10]  484 	pop	af
   42CB F1            [10]  485 	pop	af
   42CC C1            [10]  486 	pop	bc
   42CD DD 75 EC      [19]  487 	ld	-20 (ix), l
   42D0 DD 74 ED      [19]  488 	ld	-19 (ix), h
   42D3                     489 00108$:
                            490 ;src/main.c:73: for (int i =0; i < nbSlices; i++) {
   42D3 DD 34 E8      [23]  491 	inc	-24 (ix)
   42D6 C2 C8 41      [10]  492 	jp	NZ,00107$
   42D9 DD 34 E9      [23]  493 	inc	-23 (ix)
   42DC C3 C8 41      [10]  494 	jp	00107$
   42DF                     495 00109$:
   42DF DD F9         [10]  496 	ld	sp, ix
   42E1 DD E1         [14]  497 	pop	ix
   42E3 C9            [10]  498 	ret
                            499 ;src/main.c:88: void drawSpriteWithSinOffsetX(TEntity *logo, int frameCount) {
                            500 ;	---------------------------------
                            501 ; Function drawSpriteWithSinOffsetX
                            502 ; ---------------------------------
   42E4                     503 _drawSpriteWithSinOffsetX::
   42E4 DD E5         [15]  504 	push	ix
   42E6 DD 21 00 00   [14]  505 	ld	ix,#0
   42EA DD 39         [15]  506 	add	ix,sp
   42EC 21 E9 FF      [10]  507 	ld	hl, #-23
   42EF 39            [11]  508 	add	hl, sp
   42F0 F9            [ 6]  509 	ld	sp, hl
                            510 ;src/main.c:91: int sliceHeight=logo->height/nbSlices;
   42F1 DD 5E 04      [19]  511 	ld	e,4 (ix)
   42F4 DD 56 05      [19]  512 	ld	d,5 (ix)
   42F7 21 07 00      [10]  513 	ld	hl, #0x0007
   42FA 19            [11]  514 	add	hl,de
   42FB DD 75 F3      [19]  515 	ld	-13 (ix), l
   42FE DD 74 F4      [19]  516 	ld	-12 (ix), h
   4301 4E            [ 7]  517 	ld	c, (hl)
   4302 06 00         [ 7]  518 	ld	b, #0x00
   4304 D5            [11]  519 	push	de
   4305 21 32 00      [10]  520 	ld	hl, #0x0032
   4308 E5            [11]  521 	push	hl
   4309 C5            [11]  522 	push	bc
   430A CD C7 66      [17]  523 	call	__divsint
   430D F1            [10]  524 	pop	af
   430E F1            [10]  525 	pop	af
   430F D1            [10]  526 	pop	de
   4310 DD 75 ED      [19]  527 	ld	-19 (ix), l
   4313 DD 74 EE      [19]  528 	ld	-18 (ix), h
                            529 ;src/main.c:92: int sprite_offset = logo->width*sliceHeight;
   4316 21 06 00      [10]  530 	ld	hl, #0x0006
   4319 19            [11]  531 	add	hl,de
   431A DD 75 F7      [19]  532 	ld	-9 (ix), l
   431D DD 74 F8      [19]  533 	ld	-8 (ix), h
   4320 4E            [ 7]  534 	ld	c, (hl)
   4321 06 00         [ 7]  535 	ld	b, #0x00
   4323 D5            [11]  536 	push	de
   4324 DD 6E ED      [19]  537 	ld	l,-19 (ix)
   4327 DD 66 EE      [19]  538 	ld	h,-18 (ix)
   432A E5            [11]  539 	push	hl
   432B C5            [11]  540 	push	bc
   432C CD 1C 66      [17]  541 	call	__mulint
   432F F1            [10]  542 	pop	af
   4330 F1            [10]  543 	pop	af
   4331 D1            [10]  544 	pop	de
   4332 DD 75 F1      [19]  545 	ld	-15 (ix), l
   4335 DD 74 F2      [19]  546 	ld	-14 (ix), h
                            547 ;src/main.c:98: sinIdx=(frameCount/2)%240;  
   4338 DD 4E 06      [19]  548 	ld	c,6 (ix)
   433B DD 46 07      [19]  549 	ld	b,7 (ix)
   433E CB 78         [ 8]  550 	bit	7, b
   4340 28 01         [12]  551 	jr	Z,00113$
   4342 03            [ 6]  552 	inc	bc
   4343                     553 00113$:
   4343 CB 28         [ 8]  554 	sra	b
   4345 CB 19         [ 8]  555 	rr	c
   4347 D5            [11]  556 	push	de
   4348 21 F0 00      [10]  557 	ld	hl, #0x00f0
   434B E5            [11]  558 	push	hl
   434C C5            [11]  559 	push	bc
   434D CD 9A 66      [17]  560 	call	__modsint
   4350 F1            [10]  561 	pop	af
   4351 F1            [10]  562 	pop	af
   4352 D1            [10]  563 	pop	de
   4353 DD 75 EF      [19]  564 	ld	-17 (ix), l
   4356 DD 74 F0      [19]  565 	ld	-16 (ix), h
                            566 ;src/main.c:99: for (int i =0; i < nbSlices; i++) {
   4359 DD 73 FE      [19]  567 	ld	-2 (ix), e
   435C DD 72 FF      [19]  568 	ld	-1 (ix), d
   435F DD 73 F5      [19]  569 	ld	-11 (ix), e
   4362 DD 72 F6      [19]  570 	ld	-10 (ix), d
   4365 21 00 00      [10]  571 	ld	hl, #0x0000
   4368 E3            [19]  572 	ex	(sp), hl
   4369                     573 00109$:
   4369 DD 7E E9      [19]  574 	ld	a, -23 (ix)
   436C D6 32         [ 7]  575 	sub	a, #0x32
   436E DD 7E EA      [19]  576 	ld	a, -22 (ix)
   4371 17            [ 4]  577 	rla
   4372 3F            [ 4]  578 	ccf
   4373 1F            [ 4]  579 	rra
   4374 DE 80         [ 7]  580 	sbc	a, #0x80
   4376 D2 A2 44      [10]  581 	jp	NC, 00111$
                            582 ;src/main.c:101: if (sinIdx<120) {
   4379 DD 7E EF      [19]  583 	ld	a, -17 (ix)
   437C D6 78         [ 7]  584 	sub	a, #0x78
   437E DD 7E F0      [19]  585 	ld	a, -16 (ix)
   4381 17            [ 4]  586 	rla
   4382 3F            [ 4]  587 	ccf
   4383 1F            [ 4]  588 	rra
   4384 DE 80         [ 7]  589 	sbc	a, #0x80
   4386 30 0C         [12]  590 	jr	NC,00105$
                            591 ;src/main.c:102: sinVal = sin_table_2[0];
   4388 3A C8 62      [13]  592 	ld	a, (#_sin_table_2 + 0)
   438B DD 77 F9      [19]  593 	ld	-7 (ix), a
   438E DD 36 FA 00   [19]  594 	ld	-6 (ix), #0x00
   4392 18 41         [12]  595 	jr	00106$
   4394                     596 00105$:
                            597 ;src/main.c:104: if (i%2==0) {
   4394 D5            [11]  598 	push	de
   4395 21 02 00      [10]  599 	ld	hl, #0x0002
   4398 E5            [11]  600 	push	hl
   4399 DD 6E E9      [19]  601 	ld	l,-23 (ix)
   439C DD 66 EA      [19]  602 	ld	h,-22 (ix)
   439F E5            [11]  603 	push	hl
                            604 ;src/main.c:105: sinVal = sin_table_2[sinIdx-120];
   43A0 CD 9A 66      [17]  605 	call	__modsint
   43A3 F1            [10]  606 	pop	af
   43A4 F1            [10]  607 	pop	af
   43A5 D1            [10]  608 	pop	de
   43A6 DD 4E EF      [19]  609 	ld	c, -17 (ix)
                            610 ;src/main.c:104: if (i%2==0) {
   43A9 7C            [ 4]  611 	ld	a, h
   43AA B5            [ 4]  612 	or	a,l
   43AB 20 15         [12]  613 	jr	NZ,00102$
                            614 ;src/main.c:105: sinVal = sin_table_2[sinIdx-120];
   43AD 79            [ 4]  615 	ld	a, c
   43AE C6 88         [ 7]  616 	add	a, #0x88
   43B0 4F            [ 4]  617 	ld	c, a
   43B1 17            [ 4]  618 	rla
   43B2 9F            [ 4]  619 	sbc	a, a
   43B3 47            [ 4]  620 	ld	b, a
   43B4 21 C8 62      [10]  621 	ld	hl, #_sin_table_2
   43B7 09            [11]  622 	add	hl, bc
   43B8 4E            [ 7]  623 	ld	c, (hl)
   43B9 DD 71 F9      [19]  624 	ld	-7 (ix), c
   43BC DD 36 FA 00   [19]  625 	ld	-6 (ix), #0x00
   43C0 18 13         [12]  626 	jr	00106$
   43C2                     627 00102$:
                            628 ;src/main.c:107: sinVal = sin_table_2[240-sinIdx];
   43C2 3E F0         [ 7]  629 	ld	a, #0xf0
   43C4 91            [ 4]  630 	sub	a, c
   43C5 4F            [ 4]  631 	ld	c, a
   43C6 17            [ 4]  632 	rla
   43C7 9F            [ 4]  633 	sbc	a, a
   43C8 47            [ 4]  634 	ld	b, a
   43C9 21 C8 62      [10]  635 	ld	hl, #_sin_table_2
   43CC 09            [11]  636 	add	hl, bc
   43CD 4E            [ 7]  637 	ld	c, (hl)
   43CE DD 71 F9      [19]  638 	ld	-7 (ix), c
   43D1 DD 36 FA 00   [19]  639 	ld	-6 (ix), #0x00
   43D5                     640 00106$:
                            641 ;src/main.c:111: screenPtr = cpct_getScreenPtr(CPCT_VMEM_START, logo->x+sinVal, 2*logo->y + (i)*sliceHeight);
   43D5 DD 6E FE      [19]  642 	ld	l,-2 (ix)
   43D8 DD 66 FF      [19]  643 	ld	h,-1 (ix)
   43DB 01 05 00      [10]  644 	ld	bc, #0x0005
   43DE 09            [11]  645 	add	hl, bc
   43DF 4E            [ 7]  646 	ld	c, (hl)
   43E0 CB 21         [ 8]  647 	sla	c
   43E2 DD 46 E9      [19]  648 	ld	b, -23 (ix)
   43E5 DD 66 ED      [19]  649 	ld	h, -19 (ix)
   43E8 D5            [11]  650 	push	de
   43E9 58            [ 4]  651 	ld	e, b
   43EA 2E 00         [ 7]  652 	ld	l, #0x00
   43EC 55            [ 4]  653 	ld	d, l
   43ED 06 08         [ 7]  654 	ld	b, #0x08
   43EF                     655 00135$:
   43EF 29            [11]  656 	add	hl, hl
   43F0 30 01         [12]  657 	jr	NC,00136$
   43F2 19            [11]  658 	add	hl, de
   43F3                     659 00136$:
   43F3 10 FA         [13]  660 	djnz	00135$
   43F5 D1            [10]  661 	pop	de
   43F6 79            [ 4]  662 	ld	a, c
   43F7 85            [ 4]  663 	add	a, l
   43F8 47            [ 4]  664 	ld	b, a
   43F9 DD 6E F5      [19]  665 	ld	l,-11 (ix)
   43FC DD 66 F6      [19]  666 	ld	h,-10 (ix)
   43FF 23            [ 6]  667 	inc	hl
   4400 23            [ 6]  668 	inc	hl
   4401 23            [ 6]  669 	inc	hl
   4402 23            [ 6]  670 	inc	hl
   4403 4E            [ 7]  671 	ld	c, (hl)
   4404 DD 6E F9      [19]  672 	ld	l, -7 (ix)
   4407 79            [ 4]  673 	ld	a, c
   4408 85            [ 4]  674 	add	a, l
   4409 D5            [11]  675 	push	de
   440A C5            [11]  676 	push	bc
   440B 33            [ 6]  677 	inc	sp
   440C F5            [11]  678 	push	af
   440D 33            [ 6]  679 	inc	sp
   440E 21 00 C0      [10]  680 	ld	hl, #0xc000
   4411 E5            [11]  681 	push	hl
   4412 CD A7 66      [17]  682 	call	_cpct_getScreenPtr
   4415 D1            [10]  683 	pop	de
   4416 DD 75 EB      [19]  684 	ld	-21 (ix), l
   4419 DD 74 EC      [19]  685 	ld	-20 (ix), h
                            686 ;src/main.c:112: cpct_drawSprite(logo->sprite+i*sprite_offset, screenPtr , logo->width, logo->height/nbSlices);
   441C DD 6E F3      [19]  687 	ld	l,-13 (ix)
   441F DD 66 F4      [19]  688 	ld	h,-12 (ix)
   4422 4E            [ 7]  689 	ld	c, (hl)
   4423 06 00         [ 7]  690 	ld	b, #0x00
   4425 D5            [11]  691 	push	de
   4426 21 32 00      [10]  692 	ld	hl, #0x0032
   4429 E5            [11]  693 	push	hl
   442A C5            [11]  694 	push	bc
   442B CD C7 66      [17]  695 	call	__divsint
   442E F1            [10]  696 	pop	af
   442F F1            [10]  697 	pop	af
   4430 D1            [10]  698 	pop	de
   4431 DD 75 F9      [19]  699 	ld	-7 (ix), l
   4434 DD 6E F7      [19]  700 	ld	l,-9 (ix)
   4437 DD 66 F8      [19]  701 	ld	h,-8 (ix)
   443A 7E            [ 7]  702 	ld	a, (hl)
   443B DD 77 FD      [19]  703 	ld	-3 (ix), a
   443E DD 7E EB      [19]  704 	ld	a, -21 (ix)
   4441 DD 77 FB      [19]  705 	ld	-5 (ix), a
   4444 DD 7E EC      [19]  706 	ld	a, -20 (ix)
   4447 DD 77 FC      [19]  707 	ld	-4 (ix), a
   444A 6B            [ 4]  708 	ld	l, e
   444B 62            [ 4]  709 	ld	h, d
   444C 4E            [ 7]  710 	ld	c, (hl)
   444D 23            [ 6]  711 	inc	hl
   444E 46            [ 7]  712 	ld	b, (hl)
   444F C5            [11]  713 	push	bc
   4450 D5            [11]  714 	push	de
   4451 DD 6E F1      [19]  715 	ld	l,-15 (ix)
   4454 DD 66 F2      [19]  716 	ld	h,-14 (ix)
   4457 E5            [11]  717 	push	hl
   4458 DD 6E E9      [19]  718 	ld	l,-23 (ix)
   445B DD 66 EA      [19]  719 	ld	h,-22 (ix)
   445E E5            [11]  720 	push	hl
   445F CD 1C 66      [17]  721 	call	__mulint
   4462 F1            [10]  722 	pop	af
   4463 F1            [10]  723 	pop	af
   4464 D1            [10]  724 	pop	de
   4465 C1            [10]  725 	pop	bc
   4466 09            [11]  726 	add	hl,bc
   4467 4D            [ 4]  727 	ld	c, l
   4468 44            [ 4]  728 	ld	b, h
   4469 D5            [11]  729 	push	de
   446A DD 66 F9      [19]  730 	ld	h, -7 (ix)
   446D DD 6E FD      [19]  731 	ld	l, -3 (ix)
   4470 E5            [11]  732 	push	hl
   4471 DD 6E FB      [19]  733 	ld	l,-5 (ix)
   4474 DD 66 FC      [19]  734 	ld	h,-4 (ix)
   4477 E5            [11]  735 	push	hl
   4478 C5            [11]  736 	push	bc
   4479 CD 75 64      [17]  737 	call	_cpct_drawSprite
   447C D1            [10]  738 	pop	de
                            739 ;src/main.c:113: sinIdx=(sinIdx+1)%240;
   447D DD 4E EF      [19]  740 	ld	c,-17 (ix)
   4480 DD 46 F0      [19]  741 	ld	b,-16 (ix)
   4483 03            [ 6]  742 	inc	bc
   4484 D5            [11]  743 	push	de
   4485 21 F0 00      [10]  744 	ld	hl, #0x00f0
   4488 E5            [11]  745 	push	hl
   4489 C5            [11]  746 	push	bc
   448A CD 9A 66      [17]  747 	call	__modsint
   448D F1            [10]  748 	pop	af
   448E F1            [10]  749 	pop	af
   448F D1            [10]  750 	pop	de
   4490 DD 75 EF      [19]  751 	ld	-17 (ix), l
   4493 DD 74 F0      [19]  752 	ld	-16 (ix), h
                            753 ;src/main.c:99: for (int i =0; i < nbSlices; i++) {
   4496 DD 34 E9      [23]  754 	inc	-23 (ix)
   4499 C2 69 43      [10]  755 	jp	NZ,00109$
   449C DD 34 EA      [23]  756 	inc	-22 (ix)
   449F C3 69 43      [10]  757 	jp	00109$
   44A2                     758 00111$:
   44A2 DD F9         [10]  759 	ld	sp, ix
   44A4 DD E1         [14]  760 	pop	ix
   44A6 C9            [10]  761 	ret
                            762 ;src/main.c:119: void main(void) {
                            763 ;	---------------------------------
                            764 ; Function main
                            765 ; ---------------------------------
   44A7                     766 _main::
   44A7 DD E5         [15]  767 	push	ix
   44A9 DD 21 00 00   [14]  768 	ld	ix,#0
   44AD DD 39         [15]  769 	add	ix,sp
   44AF 21 D7 FF      [10]  770 	ld	hl, #-41
   44B2 39            [11]  771 	add	hl, sp
   44B3 F9            [ 6]  772 	ld	sp, hl
                            773 ;src/main.c:121: TEntity logo = {
   44B4 21 00 00      [10]  774 	ld	hl, #0x0000
   44B7 39            [11]  775 	add	hl, sp
   44B8 01 40 4F      [10]  776 	ld	bc, #_src_pic+0
   44BB 71            [ 7]  777 	ld	(hl), c
   44BC 23            [ 6]  778 	inc	hl
   44BD 70            [ 7]  779 	ld	(hl), b
   44BE 21 00 00      [10]  780 	ld	hl, #0x0000
   44C1 39            [11]  781 	add	hl, sp
   44C2 4D            [ 4]  782 	ld	c, l
   44C3 44            [ 4]  783 	ld	b, h
   44C4 21 02 00      [10]  784 	ld	hl, #0x0002
   44C7 09            [11]  785 	add	hl,bc
   44C8 DD 75 F9      [19]  786 	ld	-7 (ix), l
   44CB DD 74 FA      [19]  787 	ld	-6 (ix), h
   44CE 36 00         [10]  788 	ld	(hl), #0x00
   44D0 23            [ 6]  789 	inc	hl
   44D1 36 C0         [10]  790 	ld	(hl), #0xc0
   44D3 FD 21 04 00   [14]  791 	ld	iy, #0x0004
   44D7 FD 09         [15]  792 	add	iy, bc
   44D9 FD 36 00 00   [19]  793 	ld	0 (iy), #0x00
   44DD 21 05 00      [10]  794 	ld	hl, #0x0005
   44E0 09            [11]  795 	add	hl,bc
   44E1 EB            [ 4]  796 	ex	de,hl
   44E2 AF            [ 4]  797 	xor	a, a
   44E3 12            [ 7]  798 	ld	(de), a
   44E4 21 06 00      [10]  799 	ld	hl, #0x0006
   44E7 09            [11]  800 	add	hl,bc
   44E8 DD 75 F7      [19]  801 	ld	-9 (ix), l
   44EB DD 74 F8      [19]  802 	ld	-8 (ix), h
   44EE 36 32         [10]  803 	ld	(hl), #0x32
   44F0 21 07 00      [10]  804 	ld	hl, #0x0007
   44F3 09            [11]  805 	add	hl,bc
   44F4 DD 75 FE      [19]  806 	ld	-2 (ix), l
   44F7 DD 74 FF      [19]  807 	ld	-1 (ix), h
   44FA 36 64         [10]  808 	ld	(hl), #0x64
   44FC 21 08 00      [10]  809 	ld	hl, #0x0008
   44FF 09            [11]  810 	add	hl, bc
   4500 36 33         [10]  811 	ld	(hl), #0x33
   4502 23            [ 6]  812 	inc	hl
   4503 36 33         [10]  813 	ld	(hl), #0x33
   4505 23            [ 6]  814 	inc	hl
   4506 36 33         [10]  815 	ld	(hl), #0x33
   4508 23            [ 6]  816 	inc	hl
   4509 36 3F         [10]  817 	ld	(hl), #0x3f
   450B 21 0C 00      [10]  818 	ld	hl, #0x000c
   450E 09            [11]  819 	add	hl, bc
   450F AF            [ 4]  820 	xor	a, a
   4510 77            [ 7]  821 	ld	(hl), a
   4511 23            [ 6]  822 	inc	hl
   4512 77            [ 7]  823 	ld	(hl), a
   4513 23            [ 6]  824 	inc	hl
   4514 36 00         [10]  825 	ld	(hl), #0x00
   4516 23            [ 6]  826 	inc	hl
   4517 36 BF         [10]  827 	ld	(hl), #0xbf
   4519 21 10 00      [10]  828 	ld	hl, #0x0010
   451C 09            [11]  829 	add	hl, bc
   451D AF            [ 4]  830 	xor	a, a
   451E 77            [ 7]  831 	ld	(hl), a
   451F 23            [ 6]  832 	inc	hl
   4520 77            [ 7]  833 	ld	(hl), a
   4521 23            [ 6]  834 	inc	hl
   4522 AF            [ 4]  835 	xor	a, a
   4523 77            [ 7]  836 	ld	(hl), a
   4524 23            [ 6]  837 	inc	hl
   4525 77            [ 7]  838 	ld	(hl), a
   4526 21 14 00      [10]  839 	ld	hl, #0x0014
   4529 09            [11]  840 	add	hl, bc
   452A AF            [ 4]  841 	xor	a, a
   452B 77            [ 7]  842 	ld	(hl), a
   452C 23            [ 6]  843 	inc	hl
   452D 77            [ 7]  844 	ld	(hl), a
   452E 23            [ 6]  845 	inc	hl
   452F AF            [ 4]  846 	xor	a, a
   4530 77            [ 7]  847 	ld	(hl), a
   4531 23            [ 6]  848 	inc	hl
   4532 77            [ 7]  849 	ld	(hl), a
   4533 21 18 00      [10]  850 	ld	hl, #0x0018
   4536 09            [11]  851 	add	hl, bc
   4537 AF            [ 4]  852 	xor	a, a
   4538 77            [ 7]  853 	ld	(hl), a
   4539 23            [ 6]  854 	inc	hl
   453A 77            [ 7]  855 	ld	(hl), a
   453B 23            [ 6]  856 	inc	hl
   453C 36 80         [10]  857 	ld	(hl), #0x80
   453E 23            [ 6]  858 	inc	hl
   453F 36 3F         [10]  859 	ld	(hl), #0x3f
   4541 21 1C 00      [10]  860 	ld	hl, #0x001c
   4544 09            [11]  861 	add	hl, bc
   4545 AF            [ 4]  862 	xor	a, a
   4546 77            [ 7]  863 	ld	(hl), a
   4547 23            [ 6]  864 	inc	hl
   4548 77            [ 7]  865 	ld	(hl), a
   4549 23            [ 6]  866 	inc	hl
   454A 36 80         [10]  867 	ld	(hl), #0x80
   454C 23            [ 6]  868 	inc	hl
   454D 36 3F         [10]  869 	ld	(hl), #0x3f
                            870 ;src/main.c:131: screenPtr=cpct_getScreenPtr(CPCT_VMEM_START, logo.x, 2*logo.y + logo.height+10 );
   454F 1A            [ 7]  871 	ld	a, (de)
   4550 87            [ 4]  872 	add	a, a
   4551 5F            [ 4]  873 	ld	e, a
   4552 DD 6E FE      [19]  874 	ld	l,-2 (ix)
   4555 DD 66 FF      [19]  875 	ld	h,-1 (ix)
   4558 6E            [ 7]  876 	ld	l, (hl)
   4559 7B            [ 4]  877 	ld	a, e
   455A 85            [ 4]  878 	add	a, l
   455B C6 0A         [ 7]  879 	add	a, #0x0a
   455D FD 56 00      [19]  880 	ld	d, 0 (iy)
   4560 C5            [11]  881 	push	bc
   4561 F5            [11]  882 	push	af
   4562 33            [ 6]  883 	inc	sp
   4563 D5            [11]  884 	push	de
   4564 33            [ 6]  885 	inc	sp
   4565 21 00 C0      [10]  886 	ld	hl, #0xc000
   4568 E5            [11]  887 	push	hl
   4569 CD A7 66      [17]  888 	call	_cpct_getScreenPtr
   456C C1            [10]  889 	pop	bc
                            890 ;src/main.c:134: g_message.videopos = CPCT_VMEM_START + 160*90;
   456D 21 40 F8      [10]  891 	ld	hl, #0xf840
   4570 22 0F 67      [16]  892 	ld	(_g_message), hl
                            893 ;src/main.c:135: g_message.str[0]   = '\0';
   4573 21 11 67      [10]  894 	ld	hl, #(_g_message + 0x0002)
   4576 36 00         [10]  895 	ld	(hl), #0x00
                            896 ;src/main.c:136: g_message.time     = 0;
   4578 21 25 67      [10]  897 	ld	hl, #(_g_message + 0x0016)
   457B 36 00         [10]  898 	ld	(hl), #0x00
                            899 ;src/main.c:140: g_gravity = 0.0;
   457D FD 21 26 67   [14]  900 	ld	iy, #_g_gravity
   4581 FD 36 00 00   [19]  901 	ld	0 (iy), #0x00
   4585 FD 36 01 00   [19]  902 	ld	1 (iy), #0x00
   4589 FD 36 02 00   [19]  903 	ld	2 (iy), #0x00
   458D FD 36 03 00   [19]  904 	ld	3 (iy), #0x00
                            905 ;src/main.c:143: cpct_disableFirmware();
   4591 C5            [11]  906 	push	bc
   4592 CD 7D 66      [17]  907 	call	_cpct_disableFirmware
   4595 21 10 00      [10]  908 	ld	hl, #0x0010
   4598 E5            [11]  909 	push	hl
   4599 21 30 4F      [10]  910 	ld	hl, #_og_palette
   459C E5            [11]  911 	push	hl
   459D CD FF 65      [17]  912 	call	_cpct_fw2hw
   45A0 C1            [10]  913 	pop	bc
                            914 ;src/main.c:147: cpct_setBorder(og_palette[0]);   // Set the border
   45A1 21 30 4F      [10]  915 	ld	hl, #_og_palette + 0
   45A4 56            [ 7]  916 	ld	d, (hl)
   45A5 C5            [11]  917 	push	bc
   45A6 1E 10         [ 7]  918 	ld	e, #0x10
   45A8 D5            [11]  919 	push	de
   45A9 CD 45 64      [17]  920 	call	_cpct_setPALColour
   45AC 21 10 00      [10]  921 	ld	hl, #0x0010
   45AF E5            [11]  922 	push	hl
   45B0 21 30 4F      [10]  923 	ld	hl, #_og_palette
   45B3 E5            [11]  924 	push	hl
   45B4 CD B8 63      [17]  925 	call	_cpct_setPalette
   45B7 2E 00         [ 7]  926 	ld	l, #0x00
   45B9 CD 51 66      [17]  927 	call	_cpct_setVideoMode
   45BC C1            [10]  928 	pop	bc
                            929 ;src/main.c:156: while(1) {
   45BD DD 36 FC 32   [19]  930 	ld	-4 (ix), #0x32
   45C1 DD 36 FD 00   [19]  931 	ld	-3 (ix), #0x00
   45C5                     932 00124$:
                            933 ;src/main.c:161: updateEntities(&logo, ax, ay);
   45C5 59            [ 4]  934 	ld	e, c
   45C6 50            [ 4]  935 	ld	d, b
   45C7 C5            [11]  936 	push	bc
   45C8 21 00 00      [10]  937 	ld	hl, #0x0000
   45CB E5            [11]  938 	push	hl
   45CC 21 00 00      [10]  939 	ld	hl, #0x0000
   45CF E5            [11]  940 	push	hl
   45D0 21 00 00      [10]  941 	ld	hl, #0x0000
   45D3 E5            [11]  942 	push	hl
   45D4 21 00 00      [10]  943 	ld	hl, #0x0000
   45D7 E5            [11]  944 	push	hl
   45D8 D5            [11]  945 	push	de
   45D9 CD FB 4C      [17]  946 	call	_updateEntities
   45DC 21 0A 00      [10]  947 	ld	hl, #10
   45DF 39            [11]  948 	add	hl, sp
   45E0 F9            [ 6]  949 	ld	sp, hl
   45E1 C1            [10]  950 	pop	bc
                            951 ;src/main.c:164: if (frameCount==0) {
   45E2 FD 21 2A 67   [14]  952 	ld	iy, #_frameCount
   45E6 FD 7E 01      [19]  953 	ld	a, 1 (iy)
   45E9 FD B6 00      [19]  954 	or	a,0 (iy)
   45EC CA 23 47      [10]  955 	jp	Z, 00122$
                            956 ;src/main.c:180: else if (frameCount < EFFECT_1) {
   45EF ED 5B 2C 41   [20]  957 	ld	de, (_EFFECT_1)
   45F3 FD 7E 00      [19]  958 	ld	a, 0 (iy)
   45F6 93            [ 4]  959 	sub	a, e
   45F7 FD 7E 01      [19]  960 	ld	a, 1 (iy)
   45FA 9A            [ 4]  961 	sbc	a, d
   45FB E2 00 46      [10]  962 	jp	PO, 00164$
   45FE EE 80         [ 7]  963 	xor	a, #0x80
   4600                     964 00164$:
   4600 F2 3C 46      [10]  965 	jp	P, 00118$
                            966 ;src/main.c:181: cpct_drawSprite(logo.sprite, logo.videopos, logo.width, logo.height);
   4603 DD 6E FE      [19]  967 	ld	l,-2 (ix)
   4606 DD 66 FF      [19]  968 	ld	h,-1 (ix)
   4609 7E            [ 7]  969 	ld	a, (hl)
   460A DD 6E F7      [19]  970 	ld	l,-9 (ix)
   460D DD 66 F8      [19]  971 	ld	h,-8 (ix)
   4610 F5            [11]  972 	push	af
   4611 7E            [ 7]  973 	ld	a, (hl)
   4612 DD 77 FB      [19]  974 	ld	-5 (ix), a
   4615 F1            [10]  975 	pop	af
   4616 DD 6E F9      [19]  976 	ld	l,-7 (ix)
   4619 DD 66 FA      [19]  977 	ld	h,-6 (ix)
   461C 5E            [ 7]  978 	ld	e, (hl)
   461D 23            [ 6]  979 	inc	hl
   461E 56            [ 7]  980 	ld	d, (hl)
   461F 69            [ 4]  981 	ld	l, c
   4620 60            [ 4]  982 	ld	h, b
   4621 F5            [11]  983 	push	af
   4622 7E            [ 7]  984 	ld	a, (hl)
   4623 23            [ 6]  985 	inc	hl
   4624 66            [ 7]  986 	ld	h, (hl)
   4625 6F            [ 4]  987 	ld	l, a
   4626 F1            [10]  988 	pop	af
   4627 E5            [11]  989 	push	hl
   4628 FD E1         [14]  990 	pop	iy
   462A C5            [11]  991 	push	bc
   462B F5            [11]  992 	push	af
   462C 33            [ 6]  993 	inc	sp
   462D DD 7E FB      [19]  994 	ld	a, -5 (ix)
   4630 F5            [11]  995 	push	af
   4631 33            [ 6]  996 	inc	sp
   4632 D5            [11]  997 	push	de
   4633 FD E5         [15]  998 	push	iy
   4635 CD 75 64      [17]  999 	call	_cpct_drawSprite
   4638 C1            [10] 1000 	pop	bc
   4639 C3 23 47      [10] 1001 	jp	00122$
   463C                    1002 00118$:
                           1003 ;src/main.c:183: } else if (frameCount == EFFECT_1) {
   463C FD 21 2A 67   [14] 1004 	ld	iy, #_frameCount
   4640 FD 7E 00      [19] 1005 	ld	a, 0 (iy)
   4643 93            [ 4] 1006 	sub	a, e
   4644 20 18         [12] 1007 	jr	NZ,00115$
   4646 FD 7E 01      [19] 1008 	ld	a, 1 (iy)
   4649 92            [ 4] 1009 	sub	a, d
   464A 20 12         [12] 1010 	jr	NZ,00115$
                           1011 ;src/main.c:184: cpct_clearScreen(0x00);
   464C C5            [11] 1012 	push	bc
   464D 21 00 40      [10] 1013 	ld	hl, #0x4000
   4650 E5            [11] 1014 	push	hl
   4651 AF            [ 4] 1015 	xor	a, a
   4652 F5            [11] 1016 	push	af
   4653 33            [ 6] 1017 	inc	sp
   4654 26 C0         [ 7] 1018 	ld	h, #0xc0
   4656 E5            [11] 1019 	push	hl
   4657 CD 6F 66      [17] 1020 	call	_cpct_memset
   465A C1            [10] 1021 	pop	bc
   465B C3 23 47      [10] 1022 	jp	00122$
   465E                    1023 00115$:
                           1024 ;src/main.c:186: else if (frameCount < EFFECT_2) {
   465E ED 5B 2E 41   [20] 1025 	ld	de, (_EFFECT_2)
   4662 FD 21 2A 67   [14] 1026 	ld	iy, #_frameCount
   4666 FD 7E 00      [19] 1027 	ld	a, 0 (iy)
   4669 93            [ 4] 1028 	sub	a, e
   466A FD 7E 01      [19] 1029 	ld	a, 1 (iy)
   466D 9A            [ 4] 1030 	sbc	a, d
   466E E2 73 46      [10] 1031 	jp	PO, 00167$
   4671 EE 80         [ 7] 1032 	xor	a, #0x80
   4673                    1033 00167$:
   4673 F2 C5 46      [10] 1034 	jp	P, 00112$
                           1035 ;src/main.c:187: drawSpriteWithSinOffset(&logo, frameCount, sinStart);
   4676 59            [ 4] 1036 	ld	e, c
   4677 50            [ 4] 1037 	ld	d, b
   4678 C5            [11] 1038 	push	bc
   4679 DD 6E FC      [19] 1039 	ld	l,-4 (ix)
   467C DD 66 FD      [19] 1040 	ld	h,-3 (ix)
   467F E5            [11] 1041 	push	hl
   4680 2A 2A 67      [16] 1042 	ld	hl, (_frameCount)
   4683 E5            [11] 1043 	push	hl
   4684 D5            [11] 1044 	push	de
   4685 CD 3B 41      [17] 1045 	call	_drawSpriteWithSinOffset
   4688 21 06 00      [10] 1046 	ld	hl, #6
   468B 39            [11] 1047 	add	hl, sp
   468C F9            [ 6] 1048 	ld	sp, hl
   468D C1            [10] 1049 	pop	bc
                           1050 ;src/main.c:188: if (sinStart>0) {
   468E AF            [ 4] 1051 	xor	a, a
   468F DD BE FC      [19] 1052 	cp	a, -4 (ix)
   4692 DD 9E FD      [19] 1053 	sbc	a, -3 (ix)
   4695 E2 9A 46      [10] 1054 	jp	PO, 00168$
   4698 EE 80         [ 7] 1055 	xor	a, #0x80
   469A                    1056 00168$:
   469A F2 AA 46      [10] 1057 	jp	P, 00102$
                           1058 ;src/main.c:189: sinStart--;
   469D DD 6E FC      [19] 1059 	ld	l,-4 (ix)
   46A0 DD 66 FD      [19] 1060 	ld	h,-3 (ix)
   46A3 2B            [ 6] 1061 	dec	hl
   46A4 DD 75 FC      [19] 1062 	ld	-4 (ix), l
   46A7 DD 74 FD      [19] 1063 	ld	-3 (ix), h
   46AA                    1064 00102$:
                           1065 ;src/main.c:191: if (sinStart==5) {
   46AA DD 7E FC      [19] 1066 	ld	a, -4 (ix)
   46AD D6 05         [ 7] 1067 	sub	a, #0x05
   46AF DD B6 FD      [19] 1068 	or	a, -3 (ix)
   46B2 20 6F         [12] 1069 	jr	NZ,00122$
                           1070 ;src/main.c:192: cpct_clearScreen(0x00);
   46B4 C5            [11] 1071 	push	bc
   46B5 21 00 40      [10] 1072 	ld	hl, #0x4000
   46B8 E5            [11] 1073 	push	hl
   46B9 AF            [ 4] 1074 	xor	a, a
   46BA F5            [11] 1075 	push	af
   46BB 33            [ 6] 1076 	inc	sp
   46BC 26 C0         [ 7] 1077 	ld	h, #0xc0
   46BE E5            [11] 1078 	push	hl
   46BF CD 6F 66      [17] 1079 	call	_cpct_memset
   46C2 C1            [10] 1080 	pop	bc
   46C3 18 5E         [12] 1081 	jr	00122$
   46C5                    1082 00112$:
                           1083 ;src/main.c:195: else if (frameCount == EFFECT_2) {
   46C5 FD 21 2A 67   [14] 1084 	ld	iy, #_frameCount
   46C9 FD 7E 00      [19] 1085 	ld	a, 0 (iy)
   46CC 93            [ 4] 1086 	sub	a, e
   46CD 20 17         [12] 1087 	jr	NZ,00109$
   46CF FD 7E 01      [19] 1088 	ld	a, 1 (iy)
   46D2 92            [ 4] 1089 	sub	a, d
   46D3 20 11         [12] 1090 	jr	NZ,00109$
                           1091 ;src/main.c:196: cpct_clearScreen(0x00);
   46D5 C5            [11] 1092 	push	bc
   46D6 21 00 40      [10] 1093 	ld	hl, #0x4000
   46D9 E5            [11] 1094 	push	hl
   46DA AF            [ 4] 1095 	xor	a, a
   46DB F5            [11] 1096 	push	af
   46DC 33            [ 6] 1097 	inc	sp
   46DD 26 C0         [ 7] 1098 	ld	h, #0xc0
   46DF E5            [11] 1099 	push	hl
   46E0 CD 6F 66      [17] 1100 	call	_cpct_memset
   46E3 C1            [10] 1101 	pop	bc
   46E4 18 3D         [12] 1102 	jr	00122$
   46E6                    1103 00109$:
                           1104 ;src/main.c:198: else if (frameCount < EFFECT_3) {
   46E6 ED 5B 30 41   [20] 1105 	ld	de, (_EFFECT_3)
   46EA FD 21 2A 67   [14] 1106 	ld	iy, #_frameCount
   46EE FD 7E 00      [19] 1107 	ld	a, 0 (iy)
   46F1 93            [ 4] 1108 	sub	a, e
   46F2 FD 7E 01      [19] 1109 	ld	a, 1 (iy)
   46F5 9A            [ 4] 1110 	sbc	a, d
   46F6 E2 FB 46      [10] 1111 	jp	PO, 00173$
   46F9 EE 80         [ 7] 1112 	xor	a, #0x80
   46FB                    1113 00173$:
   46FB F2 0E 47      [10] 1114 	jp	P, 00106$
                           1115 ;src/main.c:200: drawSpriteWithSinOffsetX(&logo, frameCount);
   46FE 59            [ 4] 1116 	ld	e, c
   46FF 50            [ 4] 1117 	ld	d, b
   4700 C5            [11] 1118 	push	bc
   4701 2A 2A 67      [16] 1119 	ld	hl, (_frameCount)
   4704 E5            [11] 1120 	push	hl
   4705 D5            [11] 1121 	push	de
   4706 CD E4 42      [17] 1122 	call	_drawSpriteWithSinOffsetX
   4709 F1            [10] 1123 	pop	af
   470A F1            [10] 1124 	pop	af
   470B C1            [10] 1125 	pop	bc
   470C 18 15         [12] 1126 	jr	00122$
   470E                    1127 00106$:
                           1128 ;src/main.c:203: cpct_clearScreen(0x00);
   470E C5            [11] 1129 	push	bc
   470F 21 00 40      [10] 1130 	ld	hl, #0x4000
   4712 E5            [11] 1131 	push	hl
   4713 AF            [ 4] 1132 	xor	a, a
   4714 F5            [11] 1133 	push	af
   4715 33            [ 6] 1134 	inc	sp
   4716 26 C0         [ 7] 1135 	ld	h, #0xc0
   4718 E5            [11] 1136 	push	hl
   4719 CD 6F 66      [17] 1137 	call	_cpct_memset
   471C C1            [10] 1138 	pop	bc
                           1139 ;src/main.c:204: frameCount=0;
   471D 21 00 00      [10] 1140 	ld	hl, #0x0000
   4720 22 2A 67      [16] 1141 	ld	(_frameCount), hl
   4723                    1142 00122$:
                           1143 ;src/main.c:207: frameCount++;
   4723 FD 21 2A 67   [14] 1144 	ld	iy, #_frameCount
   4727 FD 34 00      [23] 1145 	inc	0 (iy)
   472A C2 C5 45      [10] 1146 	jp	NZ,00124$
   472D FD 34 01      [23] 1147 	inc	1 (iy)
   4730 C3 C5 45      [10] 1148 	jp	00124$
                           1149 	.area _CODE
                           1150 	.area _INITIALIZER
   7386                    1151 __xinit__frameCount:
   7386 00 00              1152 	.dw #0x0000
                           1153 	.area _CABS (ABS)
