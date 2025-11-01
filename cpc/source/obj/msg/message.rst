                              1 ;--------------------------------------------------------
                              2 ; File Created by SDCC : free open source ANSI-C Compiler
                              3 ; Version 3.6.8 #9946 (Linux)
                              4 ;--------------------------------------------------------
                              5 	.module message
                              6 	.optsdcc -mz80
                              7 	
                              8 ;--------------------------------------------------------
                              9 ; Public variables in this module
                             10 ;--------------------------------------------------------
                             11 	.globl _cpct_drawStringM0
                             12 	.globl _g_message
                             13 	.globl _drawMessage
                             14 	.globl _strcpy
                             15 	.globl _concatNum
                             16 ;--------------------------------------------------------
                             17 ; special function registers
                             18 ;--------------------------------------------------------
                             19 ;--------------------------------------------------------
                             20 ; ram data
                             21 ;--------------------------------------------------------
                             22 	.area _DATA
   670F                      23 _g_message::
   670F                      24 	.ds 23
                             25 ;--------------------------------------------------------
                             26 ; ram data
                             27 ;--------------------------------------------------------
                             28 	.area _INITIALIZED
                             29 ;--------------------------------------------------------
                             30 ; absolute external ram data
                             31 ;--------------------------------------------------------
                             32 	.area _DABS (ABS)
                             33 ;--------------------------------------------------------
                             34 ; global & static initialisations
                             35 ;--------------------------------------------------------
                             36 	.area _HOME
                             37 	.area _GSINIT
                             38 	.area _GSFINAL
                             39 	.area _GSINIT
                             40 ;--------------------------------------------------------
                             41 ; Home
                             42 ;--------------------------------------------------------
                             43 	.area _HOME
                             44 	.area _HOME
                             45 ;--------------------------------------------------------
                             46 ; code
                             47 ;--------------------------------------------------------
                             48 	.area _CODE
                             49 ;src/msg/message.c:26: void drawMessage() {
                             50 ;	---------------------------------
                             51 ; Function drawMessage
                             52 ; ---------------------------------
   4733                      53 _drawMessage::
   4733 DD E5         [15]   54 	push	ix
   4735 DD 21 00 00   [14]   55 	ld	ix,#0
   4739 DD 39         [15]   56 	add	ix,sp
   473B F5            [11]   57 	push	af
                             58 ;src/msg/message.c:28: if (g_message.time > 1) {
   473C 01 0F 67      [10]   59 	ld	bc, #_g_message+0
   473F 21 25 67      [10]   60 	ld	hl, #(_g_message + 0x0016) + 0
   4742 5E            [ 7]   61 	ld	e, (hl)
                             62 ;src/msg/message.c:30: cpct_drawStringM0(g_message.str, g_message.videopos, 2, 0);
                             63 ;src/msg/message.c:28: if (g_message.time > 1) {
   4743 3E 01         [ 7]   64 	ld	a, #0x01
   4745 93            [ 4]   65 	sub	a, e
   4746 30 21         [12]   66 	jr	NC,00104$
                             67 ;src/msg/message.c:30: cpct_drawStringM0(g_message.str, g_message.videopos, 2, 0);
   4748 69            [ 4]   68 	ld	l, c
   4749 60            [ 4]   69 	ld	h, b
   474A 4E            [ 7]   70 	ld	c, (hl)
   474B 23            [ 6]   71 	inc	hl
   474C 46            [ 7]   72 	ld	b, (hl)
   474D 21 02 00      [10]   73 	ld	hl, #0x0002
   4750 E5            [11]   74 	push	hl
   4751 C5            [11]   75 	push	bc
   4752 21 11 67      [10]   76 	ld	hl, #(_g_message + 0x0002)
   4755 E5            [11]   77 	push	hl
   4756 CD 51 64      [17]   78 	call	_cpct_drawStringM0
   4759 21 06 00      [10]   79 	ld	hl, #6
   475C 39            [11]   80 	add	hl, sp
   475D F9            [ 6]   81 	ld	sp, hl
                             82 ;src/msg/message.c:31: g_message.time--;
   475E 21 25 67      [10]   83 	ld	hl, #(_g_message + 0x0016) + 0
   4761 4E            [ 7]   84 	ld	c, (hl)
   4762 0D            [ 4]   85 	dec	c
   4763 21 25 67      [10]   86 	ld	hl, #(_g_message + 0x0016)
   4766 71            [ 7]   87 	ld	(hl), c
   4767 18 25         [12]   88 	jr	00106$
   4769                      89 00104$:
                             90 ;src/msg/message.c:32: } else if (g_message.time > 0) {
   4769 7B            [ 4]   91 	ld	a, e
   476A B7            [ 4]   92 	or	a, a
   476B 28 21         [12]   93 	jr	Z,00106$
                             94 ;src/msg/message.c:34: cpct_drawStringM0(g_message.str, g_message.videopos, 0, 0);
   476D 0A            [ 7]   95 	ld	a, (bc)
   476E DD 77 FE      [19]   96 	ld	-2 (ix), a
   4771 03            [ 6]   97 	inc	bc
   4772 0A            [ 7]   98 	ld	a, (bc)
   4773 DD 77 FF      [19]   99 	ld	-1 (ix), a
   4776 C1            [10]  100 	pop	bc
   4777 C5            [11]  101 	push	bc
   4778 21 00 00      [10]  102 	ld	hl, #0x0000
   477B E5            [11]  103 	push	hl
   477C C5            [11]  104 	push	bc
   477D 21 11 67      [10]  105 	ld	hl, #(_g_message + 0x0002)
   4780 E5            [11]  106 	push	hl
   4781 CD 51 64      [17]  107 	call	_cpct_drawStringM0
   4784 21 06 00      [10]  108 	ld	hl, #6
   4787 39            [11]  109 	add	hl, sp
   4788 F9            [ 6]  110 	ld	sp, hl
                            111 ;src/msg/message.c:35: g_message.time=0;
   4789 21 25 67      [10]  112 	ld	hl, #(_g_message + 0x0016)
   478C 36 00         [10]  113 	ld	(hl), #0x00
   478E                     114 00106$:
   478E DD F9         [10]  115 	ld	sp, ix
   4790 DD E1         [14]  116 	pop	ix
   4792 C9            [10]  117 	ret
                            118 ;src/msg/message.c:42: void strcpy(i8* to, const i8* from){
                            119 ;	---------------------------------
                            120 ; Function strcpy
                            121 ; ---------------------------------
   4793                     122 _strcpy::
                            123 ;src/msg/message.c:43: while (*to++ = *from++);
   4793 21 04 00      [10]  124 	ld	hl, #4
   4796 39            [11]  125 	add	hl, sp
   4797 4E            [ 7]  126 	ld	c, (hl)
   4798 23            [ 6]  127 	inc	hl
   4799 46            [ 7]  128 	ld	b, (hl)
   479A 21 02 00      [10]  129 	ld	hl, #2
   479D 39            [11]  130 	add	hl, sp
   479E 5E            [ 7]  131 	ld	e, (hl)
   479F 23            [ 6]  132 	inc	hl
   47A0 56            [ 7]  133 	ld	d, (hl)
   47A1                     134 00101$:
   47A1 0A            [ 7]  135 	ld	a, (bc)
   47A2 03            [ 6]  136 	inc	bc
   47A3 12            [ 7]  137 	ld	(de), a
   47A4 13            [ 6]  138 	inc	de
   47A5 B7            [ 4]  139 	or	a, a
   47A6 20 F9         [12]  140 	jr	NZ,00101$
   47A8 C9            [10]  141 	ret
                            142 ;src/msg/message.c:50: void concatNum (i8* to, i8 num) {
                            143 ;	---------------------------------
                            144 ; Function concatNum
                            145 ; ---------------------------------
   47A9                     146 _concatNum::
   47A9 DD E5         [15]  147 	push	ix
   47AB DD 21 00 00   [14]  148 	ld	ix,#0
   47AF DD 39         [15]  149 	add	ix,sp
   47B1 21 FA FF      [10]  150 	ld	hl, #-6
   47B4 39            [11]  151 	add	hl, sp
   47B5 F9            [ 6]  152 	ld	sp, hl
                            153 ;src/msg/message.c:51: i8 digits[5] = { 32, 48, 48, 48, 0 };
   47B6 21 01 00      [10]  154 	ld	hl, #0x0001
   47B9 39            [11]  155 	add	hl, sp
   47BA 4D            [ 4]  156 	ld	c,l
   47BB 44            [ 4]  157 	ld	b,h
   47BC 36 20         [10]  158 	ld	(hl),#0x20
   47BE 69            [ 4]  159 	ld	l, c
   47BF 60            [ 4]  160 	ld	h, b
   47C0 23            [ 6]  161 	inc	hl
   47C1 36 30         [10]  162 	ld	(hl), #0x30
   47C3 69            [ 4]  163 	ld	l, c
   47C4 60            [ 4]  164 	ld	h, b
   47C5 23            [ 6]  165 	inc	hl
   47C6 23            [ 6]  166 	inc	hl
   47C7 36 30         [10]  167 	ld	(hl), #0x30
   47C9 69            [ 4]  168 	ld	l, c
   47CA 60            [ 4]  169 	ld	h, b
   47CB 23            [ 6]  170 	inc	hl
   47CC 23            [ 6]  171 	inc	hl
   47CD 23            [ 6]  172 	inc	hl
   47CE 36 30         [10]  173 	ld	(hl), #0x30
   47D0 21 04 00      [10]  174 	ld	hl, #0x0004
   47D3 09            [11]  175 	add	hl, bc
   47D4 36 00         [10]  176 	ld	(hl), #0x00
                            177 ;src/msg/message.c:55: if (num < 0) {
   47D6 DD CB 06 7E   [20]  178 	bit	7, 6 (ix)
   47DA 28 0A         [12]  179 	jr	Z,00102$
                            180 ;src/msg/message.c:56: unum = -num;
   47DC AF            [ 4]  181 	xor	a, a
   47DD DD 96 06      [19]  182 	sub	a, 6 (ix)
   47E0 57            [ 4]  183 	ld	d, a
                            184 ;src/msg/message.c:57: digits[0]=45;
   47E1 3E 2D         [ 7]  185 	ld	a, #0x2d
   47E3 02            [ 7]  186 	ld	(bc), a
   47E4 18 03         [12]  187 	jr	00113$
   47E6                     188 00102$:
                            189 ;src/msg/message.c:59: unum = num;
   47E6 DD 56 06      [19]  190 	ld	d, 6 (ix)
                            191 ;src/msg/message.c:63: for (d=3; d != 0; --d) {
   47E9                     192 00113$:
   47E9 1E 03         [ 7]  193 	ld	e, #0x03
   47EB                     194 00106$:
                            195 ;src/msg/message.c:64: u8 r=unum % 10;
   47EB C5            [11]  196 	push	bc
   47EC D5            [11]  197 	push	de
   47ED 3E 0A         [ 7]  198 	ld	a, #0x0a
   47EF F5            [11]  199 	push	af
   47F0 33            [ 6]  200 	inc	sp
   47F1 D5            [11]  201 	push	de
   47F2 33            [ 6]  202 	inc	sp
   47F3 CD 1A 65      [17]  203 	call	__moduchar
   47F6 F1            [10]  204 	pop	af
   47F7 D1            [10]  205 	pop	de
                            206 ;src/msg/message.c:65: unum /= 10;
   47F8 DD 75 FA      [19]  207 	ld	-6 (ix), l
   47FB D5            [11]  208 	push	de
   47FC 3E 0A         [ 7]  209 	ld	a, #0x0a
   47FE F5            [11]  210 	push	af
   47FF 33            [ 6]  211 	inc	sp
   4800 D5            [11]  212 	push	de
   4801 33            [ 6]  213 	inc	sp
   4802 CD C6 65      [17]  214 	call	__divuchar
   4805 F1            [10]  215 	pop	af
   4806 D1            [10]  216 	pop	de
   4807 C1            [10]  217 	pop	bc
   4808 55            [ 4]  218 	ld	d, l
                            219 ;src/msg/message.c:66: digits[d]=48 + r;
   4809 6B            [ 4]  220 	ld	l,e
   480A 26 00         [ 7]  221 	ld	h,#0x00
   480C 09            [11]  222 	add	hl, bc
   480D DD 7E FA      [19]  223 	ld	a, -6 (ix)
   4810 C6 30         [ 7]  224 	add	a, #0x30
   4812 77            [ 7]  225 	ld	(hl), a
                            226 ;src/msg/message.c:63: for (d=3; d != 0; --d) {
   4813 1D            [ 4]  227 	dec e
   4814 20 D5         [12]  228 	jr	NZ,00106$
                            229 ;src/msg/message.c:71: for (d=0; d<5; d++){
   4816 DD 5E 04      [19]  230 	ld	e, 4 (ix)
   4819 DD 56 05      [19]  231 	ld	d, 5 (ix)
   481C D5            [11]  232 	push	de
   481D FD E1         [14]  233 	pop	iy
   481F 1E 00         [ 7]  234 	ld	e, #0x00
   4821                     235 00108$:
                            236 ;src/msg/message.c:72: *to++ = digits[d];
   4821 6B            [ 4]  237 	ld	l,e
   4822 26 00         [ 7]  238 	ld	h,#0x00
   4824 09            [11]  239 	add	hl, bc
   4825 56            [ 7]  240 	ld	d, (hl)
   4826 FD 72 00      [19]  241 	ld	0 (iy), d
   4829 FD 23         [10]  242 	inc	iy
                            243 ;src/msg/message.c:71: for (d=0; d<5; d++){
   482B 1C            [ 4]  244 	inc	e
   482C 7B            [ 4]  245 	ld	a, e
   482D D6 05         [ 7]  246 	sub	a, #0x05
   482F 38 F0         [12]  247 	jr	C,00108$
   4831 DD F9         [10]  248 	ld	sp, ix
   4833 DD E1         [14]  249 	pop	ix
   4835 C9            [10]  250 	ret
                            251 	.area _CODE
                            252 	.area _INITIALIZER
                            253 	.area _CABS (ABS)
