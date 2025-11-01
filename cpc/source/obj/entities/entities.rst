                              1 ;--------------------------------------------------------
                              2 ; File Created by SDCC : free open source ANSI-C Compiler
                              3 ; Version 3.6.8 #9946 (Linux)
                              4 ;--------------------------------------------------------
                              5 	.module entities
                              6 	.optsdcc -mz80
                              7 	
                              8 ;--------------------------------------------------------
                              9 ; Public variables in this module
                             10 ;--------------------------------------------------------
                             11 	.globl _cpct_getScreenPtr
                             12 	.globl _g_gravity
                             13 	.globl _moveEntityX
                             14 	.globl _moveEntityY
                             15 	.globl _entityPhysicsUpdate
                             16 	.globl _updateEntities
                             17 ;--------------------------------------------------------
                             18 ; special function registers
                             19 ;--------------------------------------------------------
                             20 ;--------------------------------------------------------
                             21 ; ram data
                             22 ;--------------------------------------------------------
                             23 	.area _DATA
   6726                      24 _g_gravity::
   6726                      25 	.ds 4
                             26 ;--------------------------------------------------------
                             27 ; ram data
                             28 ;--------------------------------------------------------
                             29 	.area _INITIALIZED
                             30 ;--------------------------------------------------------
                             31 ; absolute external ram data
                             32 ;--------------------------------------------------------
                             33 	.area _DABS (ABS)
                             34 ;--------------------------------------------------------
                             35 ; global & static initialisations
                             36 ;--------------------------------------------------------
                             37 	.area _HOME
                             38 	.area _GSINIT
                             39 	.area _GSFINAL
                             40 	.area _GSINIT
                             41 ;--------------------------------------------------------
                             42 ; Home
                             43 ;--------------------------------------------------------
                             44 	.area _HOME
                             45 	.area _HOME
                             46 ;--------------------------------------------------------
                             47 ; code
                             48 ;--------------------------------------------------------
                             49 	.area _CODE
                             50 ;src/entities/entities.c:38: i8 moveEntityX (TEntity* ent, i8 mx, u8 sx) {
                             51 ;	---------------------------------
                             52 ; Function moveEntityX
                             53 ; ---------------------------------
   4836                      54 _moveEntityX::
   4836 DD E5         [15]   55 	push	ix
   4838 DD 21 00 00   [14]   56 	ld	ix,#0
   483C DD 39         [15]   57 	add	ix,sp
   483E 21 F2 FF      [10]   58 	ld	hl, #-14
   4841 39            [11]   59 	add	hl, sp
   4842 F9            [ 6]   60 	ld	sp, hl
                             61 ;src/entities/entities.c:39: i8 bounced = 0;
   4843 DD 36 F3 00   [19]   62 	ld	-13 (ix), #0x00
                             63 ;src/entities/entities.c:47: if (umx <= ent->x) {
   4847 DD 7E 04      [19]   64 	ld	a, 4 (ix)
   484A DD 77 FE      [19]   65 	ld	-2 (ix), a
   484D DD 7E 05      [19]   66 	ld	a, 5 (ix)
   4850 DD 77 FF      [19]   67 	ld	-1 (ix), a
                             68 ;src/entities/entities.c:49: ent->videopos -= umx;
   4853 DD 7E FE      [19]   69 	ld	a, -2 (ix)
   4856 C6 02         [ 7]   70 	add	a, #0x02
   4858 DD 77 FC      [19]   71 	ld	-4 (ix), a
   485B DD 7E FF      [19]   72 	ld	a, -1 (ix)
   485E CE 00         [ 7]   73 	adc	a, #0x00
   4860 DD 77 FD      [19]   74 	ld	-3 (ix), a
                             75 ;src/entities/entities.c:47: if (umx <= ent->x) {
   4863 DD 7E FE      [19]   76 	ld	a, -2 (ix)
   4866 C6 04         [ 7]   77 	add	a, #0x04
   4868 DD 77 FA      [19]   78 	ld	-6 (ix), a
   486B DD 7E FF      [19]   79 	ld	a, -1 (ix)
   486E CE 00         [ 7]   80 	adc	a, #0x00
   4870 DD 77 FB      [19]   81 	ld	-5 (ix), a
                             82 ;src/entities/entities.c:42: if (mx < 0) {
   4873 DD CB 06 7E   [20]   83 	bit	7, 6 (ix)
   4877 CA 0B 49      [10]   84 	jp	Z, 00110$
                             85 ;src/entities/entities.c:44: u8 umx = -mx;
   487A AF            [ 4]   86 	xor	a, a
   487B DD 96 06      [19]   87 	sub	a, 6 (ix)
   487E DD 77 F2      [19]   88 	ld	-14 (ix), a
                             89 ;src/entities/entities.c:47: if (umx <= ent->x) {
   4881 DD 6E FA      [19]   90 	ld	l,-6 (ix)
   4884 DD 66 FB      [19]   91 	ld	h,-5 (ix)
   4887 7E            [ 7]   92 	ld	a, (hl)
   4888 DD 77 F9      [19]   93 	ld	-7 (ix), a
   488B DD 96 F2      [19]   94 	sub	a, -14 (ix)
   488E 38 50         [12]   95 	jr	C,00102$
                             96 ;src/entities/entities.c:48: ent->x        -= umx;
   4890 DD 7E F9      [19]   97 	ld	a, -7 (ix)
   4893 DD 96 F2      [19]   98 	sub	a, -14 (ix)
   4896 DD 77 F8      [19]   99 	ld	-8 (ix), a
   4899 DD 6E FA      [19]  100 	ld	l,-6 (ix)
   489C DD 66 FB      [19]  101 	ld	h,-5 (ix)
   489F DD 7E F8      [19]  102 	ld	a, -8 (ix)
   48A2 77            [ 7]  103 	ld	(hl), a
                            104 ;src/entities/entities.c:49: ent->videopos -= umx;
   48A3 DD 6E FC      [19]  105 	ld	l,-4 (ix)
   48A6 DD 66 FD      [19]  106 	ld	h,-3 (ix)
   48A9 7E            [ 7]  107 	ld	a, (hl)
   48AA DD 77 F6      [19]  108 	ld	-10 (ix), a
   48AD 23            [ 6]  109 	inc	hl
   48AE 7E            [ 7]  110 	ld	a, (hl)
   48AF DD 77 F7      [19]  111 	ld	-9 (ix), a
   48B2 DD 7E F2      [19]  112 	ld	a, -14 (ix)
   48B5 DD 77 F4      [19]  113 	ld	-12 (ix), a
   48B8 DD 36 F5 00   [19]  114 	ld	-11 (ix), #0x00
   48BC DD 7E F6      [19]  115 	ld	a, -10 (ix)
   48BF DD 96 F4      [19]  116 	sub	a, -12 (ix)
   48C2 DD 77 F4      [19]  117 	ld	-12 (ix), a
   48C5 DD 7E F7      [19]  118 	ld	a, -9 (ix)
   48C8 DD 9E F5      [19]  119 	sbc	a, -11 (ix)
   48CB DD 77 F5      [19]  120 	ld	-11 (ix), a
   48CE DD 6E FC      [19]  121 	ld	l,-4 (ix)
   48D1 DD 66 FD      [19]  122 	ld	h,-3 (ix)
   48D4 DD 7E F4      [19]  123 	ld	a, -12 (ix)
   48D7 77            [ 7]  124 	ld	(hl), a
   48D8 23            [ 6]  125 	inc	hl
   48D9 DD 7E F5      [19]  126 	ld	a, -11 (ix)
   48DC 77            [ 7]  127 	ld	(hl), a
   48DD C3 7B 49      [10]  128 	jp	00111$
   48E0                     129 00102$:
                            130 ;src/entities/entities.c:52: ent->videopos -= ent->x;
   48E0 DD 6E FC      [19]  131 	ld	l,-4 (ix)
   48E3 DD 66 FD      [19]  132 	ld	h,-3 (ix)
   48E6 4E            [ 7]  133 	ld	c, (hl)
   48E7 23            [ 6]  134 	inc	hl
   48E8 46            [ 7]  135 	ld	b, (hl)
   48E9 DD 5E F9      [19]  136 	ld	e, -7 (ix)
   48EC 16 00         [ 7]  137 	ld	d, #0x00
   48EE 79            [ 4]  138 	ld	a, c
   48EF 93            [ 4]  139 	sub	a, e
   48F0 4F            [ 4]  140 	ld	c, a
   48F1 78            [ 4]  141 	ld	a, b
   48F2 9A            [ 4]  142 	sbc	a, d
   48F3 47            [ 4]  143 	ld	b, a
   48F4 DD 6E FC      [19]  144 	ld	l,-4 (ix)
   48F7 DD 66 FD      [19]  145 	ld	h,-3 (ix)
   48FA 71            [ 7]  146 	ld	(hl), c
   48FB 23            [ 6]  147 	inc	hl
   48FC 70            [ 7]  148 	ld	(hl), b
                            149 ;src/entities/entities.c:53: ent->x         = 0;
   48FD DD 6E FA      [19]  150 	ld	l,-6 (ix)
   4900 DD 66 FB      [19]  151 	ld	h,-5 (ix)
   4903 36 00         [10]  152 	ld	(hl), #0x00
                            153 ;src/entities/entities.c:54: bounced = 1;
   4905 DD 36 F3 01   [19]  154 	ld	-13 (ix), #0x01
   4909 18 70         [12]  155 	jr	00111$
   490B                     156 00110$:
                            157 ;src/entities/entities.c:57: } else if (mx) {
   490B DD 7E 06      [19]  158 	ld	a, 6 (ix)
   490E B7            [ 4]  159 	or	a, a
   490F 28 6A         [12]  160 	jr	Z,00111$
                            161 ;src/entities/entities.c:59: u8 space_left = sx - ent->width - ent->x;
   4911 DD 6E FE      [19]  162 	ld	l,-2 (ix)
   4914 DD 66 FF      [19]  163 	ld	h,-1 (ix)
   4917 11 06 00      [10]  164 	ld	de, #0x0006
   491A 19            [11]  165 	add	hl, de
   491B DD 7E 07      [19]  166 	ld	a,7 (ix)
   491E 96            [ 7]  167 	sub	a,(hl)
   491F 4F            [ 4]  168 	ld	c, a
   4920 DD 6E FA      [19]  169 	ld	l,-6 (ix)
   4923 DD 66 FB      [19]  170 	ld	h,-5 (ix)
   4926 6E            [ 7]  171 	ld	l, (hl)
   4927 79            [ 4]  172 	ld	a, c
   4928 95            [ 4]  173 	sub	a, l
   4929 4F            [ 4]  174 	ld	c, a
                            175 ;src/entities/entities.c:60: u8 umx = mx;
   492A DD 5E 06      [19]  176 	ld	e, 6 (ix)
                            177 ;src/entities/entities.c:63: if (umx > space_left) {
   492D 79            [ 4]  178 	ld	a, c
   492E 93            [ 4]  179 	sub	a, e
   492F 30 28         [12]  180 	jr	NC,00105$
                            181 ;src/entities/entities.c:65: ent->x        += space_left;
   4931 7D            [ 4]  182 	ld	a, l
   4932 81            [ 4]  183 	add	a, c
   4933 DD 6E FA      [19]  184 	ld	l,-6 (ix)
   4936 DD 66 FB      [19]  185 	ld	h,-5 (ix)
   4939 77            [ 7]  186 	ld	(hl), a
                            187 ;src/entities/entities.c:66: ent->videopos += space_left;
   493A DD 6E FC      [19]  188 	ld	l,-4 (ix)
   493D DD 66 FD      [19]  189 	ld	h,-3 (ix)
   4940 5E            [ 7]  190 	ld	e, (hl)
   4941 23            [ 6]  191 	inc	hl
   4942 46            [ 7]  192 	ld	b, (hl)
   4943 7B            [ 4]  193 	ld	a, e
   4944 81            [ 4]  194 	add	a, c
   4945 4F            [ 4]  195 	ld	c, a
   4946 78            [ 4]  196 	ld	a, b
   4947 CE 00         [ 7]  197 	adc	a, #0x00
   4949 47            [ 4]  198 	ld	b, a
   494A DD 6E FC      [19]  199 	ld	l,-4 (ix)
   494D DD 66 FD      [19]  200 	ld	h,-3 (ix)
   4950 71            [ 7]  201 	ld	(hl), c
   4951 23            [ 6]  202 	inc	hl
   4952 70            [ 7]  203 	ld	(hl), b
                            204 ;src/entities/entities.c:67: bounced = 1;
   4953 DD 36 F3 01   [19]  205 	ld	-13 (ix), #0x01
   4957 18 22         [12]  206 	jr	00111$
   4959                     207 00105$:
                            208 ;src/entities/entities.c:69: ent->x        += umx;
   4959 7D            [ 4]  209 	ld	a, l
   495A 83            [ 4]  210 	add	a, e
   495B DD 6E FA      [19]  211 	ld	l,-6 (ix)
   495E DD 66 FB      [19]  212 	ld	h,-5 (ix)
   4961 77            [ 7]  213 	ld	(hl), a
                            214 ;src/entities/entities.c:70: ent->videopos += umx;
   4962 DD 6E FC      [19]  215 	ld	l,-4 (ix)
   4965 DD 66 FD      [19]  216 	ld	h,-3 (ix)
   4968 4E            [ 7]  217 	ld	c, (hl)
   4969 23            [ 6]  218 	inc	hl
   496A 46            [ 7]  219 	ld	b, (hl)
   496B 79            [ 4]  220 	ld	a, c
   496C 83            [ 4]  221 	add	a, e
   496D 4F            [ 4]  222 	ld	c, a
   496E 78            [ 4]  223 	ld	a, b
   496F CE 00         [ 7]  224 	adc	a, #0x00
   4971 47            [ 4]  225 	ld	b, a
   4972 DD 6E FC      [19]  226 	ld	l,-4 (ix)
   4975 DD 66 FD      [19]  227 	ld	h,-3 (ix)
   4978 71            [ 7]  228 	ld	(hl), c
   4979 23            [ 6]  229 	inc	hl
   497A 70            [ 7]  230 	ld	(hl), b
   497B                     231 00111$:
                            232 ;src/entities/entities.c:75: return bounced;
   497B DD 6E F3      [19]  233 	ld	l, -13 (ix)
   497E DD F9         [10]  234 	ld	sp, ix
   4980 DD E1         [14]  235 	pop	ix
   4982 C9            [10]  236 	ret
                            237 ;src/entities/entities.c:87: i8 moveEntityY (TEntity* ent, i8 my, u8 sy) {
                            238 ;	---------------------------------
                            239 ; Function moveEntityY
                            240 ; ---------------------------------
   4983                     241 _moveEntityY::
   4983 DD E5         [15]  242 	push	ix
   4985 DD 21 00 00   [14]  243 	ld	ix,#0
   4989 DD 39         [15]  244 	add	ix,sp
   498B 21 F8 FF      [10]  245 	ld	hl, #-8
   498E 39            [11]  246 	add	hl, sp
   498F F9            [ 6]  247 	ld	sp, hl
                            248 ;src/entities/entities.c:88: i8 bounced = 0;
   4990 0E 00         [ 7]  249 	ld	c, #0x00
                            250 ;src/entities/entities.c:96: if (umy <= ent->y) {
   4992 DD 5E 04      [19]  251 	ld	e,4 (ix)
   4995 DD 56 05      [19]  252 	ld	d,5 (ix)
                            253 ;src/entities/entities.c:98: ent->videopos  = cpct_getScreenPtr(CPCT_VMEM_START, ent->x, 2*ent->y);
   4998 21 02 00      [10]  254 	ld	hl, #0x0002
   499B 19            [11]  255 	add	hl,de
   499C DD 75 FA      [19]  256 	ld	-6 (ix), l
   499F DD 74 FB      [19]  257 	ld	-5 (ix), h
   49A2 21 04 00      [10]  258 	ld	hl, #0x0004
   49A5 19            [11]  259 	add	hl,de
   49A6 DD 75 FE      [19]  260 	ld	-2 (ix), l
   49A9 DD 74 FF      [19]  261 	ld	-1 (ix), h
                            262 ;src/entities/entities.c:96: if (umy <= ent->y) {
   49AC 21 05 00      [10]  263 	ld	hl, #0x0005
   49AF 19            [11]  264 	add	hl,de
   49B0 DD 75 FC      [19]  265 	ld	-4 (ix), l
   49B3 DD 74 FD      [19]  266 	ld	-3 (ix), h
                            267 ;src/entities/entities.c:91: if (my < 0) {
   49B6 DD CB 06 7E   [20]  268 	bit	7, 6 (ix)
   49BA 28 59         [12]  269 	jr	Z,00110$
                            270 ;src/entities/entities.c:93: u8 umy = -my;
   49BC AF            [ 4]  271 	xor	a, a
   49BD DD 96 06      [19]  272 	sub	a, 6 (ix)
   49C0 47            [ 4]  273 	ld	b, a
                            274 ;src/entities/entities.c:96: if (umy <= ent->y) {
   49C1 DD 6E FC      [19]  275 	ld	l,-4 (ix)
   49C4 DD 66 FD      [19]  276 	ld	h,-3 (ix)
                            277 ;src/entities/entities.c:97: ent->y        -= umy;
   49C7 7E            [ 7]  278 	ld	a, (hl)
   49C8 B8            [ 4]  279 	cp	a,b
   49C9 38 29         [12]  280 	jr	C,00102$
   49CB 90            [ 4]  281 	sub	a, b
   49CC DD 6E FC      [19]  282 	ld	l,-4 (ix)
   49CF DD 66 FD      [19]  283 	ld	h,-3 (ix)
   49D2 77            [ 7]  284 	ld	(hl), a
                            285 ;src/entities/entities.c:98: ent->videopos  = cpct_getScreenPtr(CPCT_VMEM_START, ent->x, 2*ent->y);
   49D3 87            [ 4]  286 	add	a, a
   49D4 57            [ 4]  287 	ld	d, a
   49D5 DD 6E FE      [19]  288 	ld	l,-2 (ix)
   49D8 DD 66 FF      [19]  289 	ld	h,-1 (ix)
   49DB 46            [ 7]  290 	ld	b, (hl)
   49DC C5            [11]  291 	push	bc
   49DD 58            [ 4]  292 	ld	e, b
   49DE D5            [11]  293 	push	de
   49DF 21 00 C0      [10]  294 	ld	hl, #0xc000
   49E2 E5            [11]  295 	push	hl
   49E3 CD A7 66      [17]  296 	call	_cpct_getScreenPtr
   49E6 EB            [ 4]  297 	ex	de,hl
   49E7 C1            [10]  298 	pop	bc
   49E8 DD 6E FA      [19]  299 	ld	l,-6 (ix)
   49EB DD 66 FB      [19]  300 	ld	h,-5 (ix)
   49EE 73            [ 7]  301 	ld	(hl), e
   49EF 23            [ 6]  302 	inc	hl
   49F0 72            [ 7]  303 	ld	(hl), d
   49F1 C3 76 4A      [10]  304 	jp	00111$
   49F4                     305 00102$:
                            306 ;src/entities/entities.c:101: ent->videopos  = CPCT_VMEM_START + ent->x;
   49F4 DD 6E FE      [19]  307 	ld	l,-2 (ix)
   49F7 DD 66 FF      [19]  308 	ld	h,-1 (ix)
   49FA 4E            [ 7]  309 	ld	c, (hl)
   49FB 3E 00         [ 7]  310 	ld	a,#0x00
   49FD C6 C0         [ 7]  311 	add	a,#0xc0
   49FF 47            [ 4]  312 	ld	b, a
   4A00 DD 6E FA      [19]  313 	ld	l,-6 (ix)
   4A03 DD 66 FB      [19]  314 	ld	h,-5 (ix)
   4A06 71            [ 7]  315 	ld	(hl), c
   4A07 23            [ 6]  316 	inc	hl
   4A08 70            [ 7]  317 	ld	(hl), b
                            318 ;src/entities/entities.c:102: ent->y         = 0;
   4A09 DD 6E FC      [19]  319 	ld	l,-4 (ix)
   4A0C DD 66 FD      [19]  320 	ld	h,-3 (ix)
   4A0F 36 00         [10]  321 	ld	(hl), #0x00
                            322 ;src/entities/entities.c:103: bounced = 1;
   4A11 0E 01         [ 7]  323 	ld	c, #0x01
   4A13 18 61         [12]  324 	jr	00111$
   4A15                     325 00110$:
                            326 ;src/entities/entities.c:106: } else if (my) {
   4A15 DD 7E 06      [19]  327 	ld	a, 6 (ix)
   4A18 B7            [ 4]  328 	or	a, a
   4A19 28 5B         [12]  329 	jr	Z,00111$
                            330 ;src/entities/entities.c:108: u8 space_left = sy - (ent->height>>1) - ent->y;
   4A1B 33            [ 6]  331 	inc	sp
   4A1C 33            [ 6]  332 	inc	sp
   4A1D D5            [11]  333 	push	de
   4A1E E1            [10]  334 	pop	hl
   4A1F E5            [11]  335 	push	hl
   4A20 11 07 00      [10]  336 	ld	de, #0x0007
   4A23 19            [11]  337 	add	hl, de
   4A24 46            [ 7]  338 	ld	b, (hl)
   4A25 CB 38         [ 8]  339 	srl	b
   4A27 DD 7E 07      [19]  340 	ld	a, 7 (ix)
   4A2A 90            [ 4]  341 	sub	a, b
   4A2B 5F            [ 4]  342 	ld	e, a
   4A2C DD 6E FC      [19]  343 	ld	l,-4 (ix)
   4A2F DD 66 FD      [19]  344 	ld	h,-3 (ix)
   4A32 46            [ 7]  345 	ld	b, (hl)
   4A33 7B            [ 4]  346 	ld	a, e
   4A34 90            [ 4]  347 	sub	a, b
   4A35 6F            [ 4]  348 	ld	l, a
                            349 ;src/entities/entities.c:109: u8 umy = my;
   4A36 DD 56 06      [19]  350 	ld	d, 6 (ix)
                            351 ;src/entities/entities.c:112: if (umy > space_left) {
   4A39 7D            [ 4]  352 	ld	a, l
   4A3A 92            [ 4]  353 	sub	a, d
   4A3B 30 0B         [12]  354 	jr	NC,00105$
                            355 ;src/entities/entities.c:114: ent->y  = sy - (ent->height>>1);
   4A3D DD 6E FC      [19]  356 	ld	l,-4 (ix)
   4A40 DD 66 FD      [19]  357 	ld	h,-3 (ix)
   4A43 73            [ 7]  358 	ld	(hl), e
                            359 ;src/entities/entities.c:115: bounced = 1;
   4A44 0E 01         [ 7]  360 	ld	c, #0x01
   4A46 18 09         [12]  361 	jr	00106$
   4A48                     362 00105$:
                            363 ;src/entities/entities.c:117: ent->y += umy;
   4A48 78            [ 4]  364 	ld	a, b
   4A49 82            [ 4]  365 	add	a, d
   4A4A DD 6E FC      [19]  366 	ld	l,-4 (ix)
   4A4D DD 66 FD      [19]  367 	ld	h,-3 (ix)
   4A50 77            [ 7]  368 	ld	(hl), a
   4A51                     369 00106$:
                            370 ;src/entities/entities.c:120: ent->videopos = cpct_getScreenPtr(CPCT_VMEM_START, ent->x, 2*ent->y);
   4A51 DD 6E FC      [19]  371 	ld	l,-4 (ix)
   4A54 DD 66 FD      [19]  372 	ld	h,-3 (ix)
   4A57 46            [ 7]  373 	ld	b, (hl)
   4A58 CB 20         [ 8]  374 	sla	b
   4A5A DD 6E FE      [19]  375 	ld	l,-2 (ix)
   4A5D DD 66 FF      [19]  376 	ld	h,-1 (ix)
   4A60 56            [ 7]  377 	ld	d, (hl)
   4A61 C5            [11]  378 	push	bc
   4A62 4A            [ 4]  379 	ld	c, d
   4A63 C5            [11]  380 	push	bc
   4A64 21 00 C0      [10]  381 	ld	hl, #0xc000
   4A67 E5            [11]  382 	push	hl
   4A68 CD A7 66      [17]  383 	call	_cpct_getScreenPtr
   4A6B EB            [ 4]  384 	ex	de,hl
   4A6C C1            [10]  385 	pop	bc
   4A6D DD 6E FA      [19]  386 	ld	l,-6 (ix)
   4A70 DD 66 FB      [19]  387 	ld	h,-5 (ix)
   4A73 73            [ 7]  388 	ld	(hl), e
   4A74 23            [ 6]  389 	inc	hl
   4A75 72            [ 7]  390 	ld	(hl), d
   4A76                     391 00111$:
                            392 ;src/entities/entities.c:123: return bounced;
   4A76 69            [ 4]  393 	ld	l, c
   4A77 DD F9         [10]  394 	ld	sp, ix
   4A79 DD E1         [14]  395 	pop	ix
   4A7B C9            [10]  396 	ret
                            397 ;src/entities/entities.c:133: void entityPhysicsUpdate (TVelocity *vel, f32 ax, f32 ay) {
                            398 ;	---------------------------------
                            399 ; Function entityPhysicsUpdate
                            400 ; ---------------------------------
   4A7C                     401 _entityPhysicsUpdate::
   4A7C DD E5         [15]  402 	push	ix
   4A7E DD 21 00 00   [14]  403 	ld	ix,#0
   4A82 DD 39         [15]  404 	add	ix,sp
   4A84 21 F4 FF      [10]  405 	ld	hl, #-12
   4A87 39            [11]  406 	add	hl, sp
   4A88 F9            [ 6]  407 	ld	sp, hl
                            408 ;src/entities/entities.c:135: vel->vx += ax;
   4A89 DD 7E 04      [19]  409 	ld	a, 4 (ix)
   4A8C DD 77 FE      [19]  410 	ld	-2 (ix), a
   4A8F DD 7E 05      [19]  411 	ld	a, 5 (ix)
   4A92 DD 77 FF      [19]  412 	ld	-1 (ix), a
   4A95 DD 6E FE      [19]  413 	ld	l,-2 (ix)
   4A98 DD 66 FF      [19]  414 	ld	h,-1 (ix)
   4A9B 4E            [ 7]  415 	ld	c, (hl)
   4A9C 23            [ 6]  416 	inc	hl
   4A9D 46            [ 7]  417 	ld	b, (hl)
   4A9E 23            [ 6]  418 	inc	hl
   4A9F 5E            [ 7]  419 	ld	e, (hl)
   4AA0 23            [ 6]  420 	inc	hl
   4AA1 56            [ 7]  421 	ld	d, (hl)
   4AA2 DD 6E 08      [19]  422 	ld	l,8 (ix)
   4AA5 DD 66 09      [19]  423 	ld	h,9 (ix)
   4AA8 E5            [11]  424 	push	hl
   4AA9 DD 6E 06      [19]  425 	ld	l,6 (ix)
   4AAC DD 66 07      [19]  426 	ld	h,7 (ix)
   4AAF E5            [11]  427 	push	hl
   4AB0 D5            [11]  428 	push	de
   4AB1 C5            [11]  429 	push	bc
   4AB2 CD BC 6C      [17]  430 	call	___fsadd
   4AB5 F1            [10]  431 	pop	af
   4AB6 F1            [10]  432 	pop	af
   4AB7 F1            [10]  433 	pop	af
   4AB8 F1            [10]  434 	pop	af
   4AB9 DD 72 FD      [19]  435 	ld	-3 (ix), d
   4ABC DD 73 FC      [19]  436 	ld	-4 (ix), e
   4ABF DD 74 FB      [19]  437 	ld	-5 (ix), h
   4AC2 DD 75 FA      [19]  438 	ld	-6 (ix), l
   4AC5 DD 5E FE      [19]  439 	ld	e,-2 (ix)
   4AC8 DD 56 FF      [19]  440 	ld	d,-1 (ix)
   4ACB 21 06 00      [10]  441 	ld	hl, #0x0006
   4ACE 39            [11]  442 	add	hl, sp
   4ACF 01 04 00      [10]  443 	ld	bc, #0x0004
   4AD2 ED B0         [21]  444 	ldir
                            445 ;src/entities/entities.c:136: vel->vy += ay;
   4AD4 DD 7E FE      [19]  446 	ld	a, -2 (ix)
   4AD7 C6 04         [ 7]  447 	add	a, #0x04
   4AD9 DD 77 F8      [19]  448 	ld	-8 (ix), a
   4ADC DD 7E FF      [19]  449 	ld	a, -1 (ix)
   4ADF CE 00         [ 7]  450 	adc	a, #0x00
   4AE1 DD 77 F9      [19]  451 	ld	-7 (ix), a
   4AE4 DD 6E F8      [19]  452 	ld	l,-8 (ix)
   4AE7 DD 66 F9      [19]  453 	ld	h,-7 (ix)
   4AEA 4E            [ 7]  454 	ld	c, (hl)
   4AEB 23            [ 6]  455 	inc	hl
   4AEC 46            [ 7]  456 	ld	b, (hl)
   4AED 23            [ 6]  457 	inc	hl
   4AEE 5E            [ 7]  458 	ld	e, (hl)
   4AEF 23            [ 6]  459 	inc	hl
   4AF0 56            [ 7]  460 	ld	d, (hl)
   4AF1 DD 6E 0C      [19]  461 	ld	l,12 (ix)
   4AF4 DD 66 0D      [19]  462 	ld	h,13 (ix)
   4AF7 E5            [11]  463 	push	hl
   4AF8 DD 6E 0A      [19]  464 	ld	l,10 (ix)
   4AFB DD 66 0B      [19]  465 	ld	h,11 (ix)
   4AFE E5            [11]  466 	push	hl
   4AFF D5            [11]  467 	push	de
   4B00 C5            [11]  468 	push	bc
   4B01 CD BC 6C      [17]  469 	call	___fsadd
   4B04 F1            [10]  470 	pop	af
   4B05 F1            [10]  471 	pop	af
   4B06 F1            [10]  472 	pop	af
   4B07 F1            [10]  473 	pop	af
   4B08 4D            [ 4]  474 	ld	c, l
   4B09 44            [ 4]  475 	ld	b, h
   4B0A DD 6E F8      [19]  476 	ld	l,-8 (ix)
   4B0D DD 66 F9      [19]  477 	ld	h,-7 (ix)
   4B10 71            [ 7]  478 	ld	(hl), c
   4B11 23            [ 6]  479 	inc	hl
   4B12 70            [ 7]  480 	ld	(hl), b
   4B13 23            [ 6]  481 	inc	hl
   4B14 73            [ 7]  482 	ld	(hl), e
   4B15 23            [ 6]  483 	inc	hl
   4B16 72            [ 7]  484 	ld	(hl), d
                            485 ;src/entities/entities.c:139: vel->vy += g_gravity;
   4B17 2A 28 67      [16]  486 	ld	hl, (_g_gravity + 2)
   4B1A E5            [11]  487 	push	hl
   4B1B 2A 26 67      [16]  488 	ld	hl, (_g_gravity)
   4B1E E5            [11]  489 	push	hl
   4B1F D5            [11]  490 	push	de
   4B20 C5            [11]  491 	push	bc
   4B21 CD BC 6C      [17]  492 	call	___fsadd
   4B24 F1            [10]  493 	pop	af
   4B25 F1            [10]  494 	pop	af
   4B26 F1            [10]  495 	pop	af
   4B27 F1            [10]  496 	pop	af
   4B28 4D            [ 4]  497 	ld	c, l
   4B29 44            [ 4]  498 	ld	b, h
   4B2A DD 6E F8      [19]  499 	ld	l,-8 (ix)
   4B2D DD 66 F9      [19]  500 	ld	h,-7 (ix)
   4B30 71            [ 7]  501 	ld	(hl), c
   4B31 23            [ 6]  502 	inc	hl
   4B32 70            [ 7]  503 	ld	(hl), b
   4B33 23            [ 6]  504 	inc	hl
   4B34 73            [ 7]  505 	ld	(hl), e
   4B35 23            [ 6]  506 	inc	hl
   4B36 72            [ 7]  507 	ld	(hl), d
                            508 ;src/entities/entities.c:142: if      (vel->vx >  vel->max_x) vel->vx= vel->max_x;
   4B37 DD 6E FE      [19]  509 	ld	l,-2 (ix)
   4B3A DD 66 FF      [19]  510 	ld	h,-1 (ix)
   4B3D 4E            [ 7]  511 	ld	c, (hl)
   4B3E 23            [ 6]  512 	inc	hl
   4B3F 46            [ 7]  513 	ld	b, (hl)
   4B40 23            [ 6]  514 	inc	hl
   4B41 5E            [ 7]  515 	ld	e, (hl)
   4B42 23            [ 6]  516 	inc	hl
   4B43 56            [ 7]  517 	ld	d, (hl)
   4B44 DD 6E FE      [19]  518 	ld	l,-2 (ix)
   4B47 DD 66 FF      [19]  519 	ld	h,-1 (ix)
   4B4A C5            [11]  520 	push	bc
   4B4B 01 10 00      [10]  521 	ld	bc, #0x0010
   4B4E 09            [11]  522 	add	hl, bc
   4B4F C1            [10]  523 	pop	bc
   4B50 7E            [ 7]  524 	ld	a, (hl)
   4B51 DD 77 F4      [19]  525 	ld	-12 (ix), a
   4B54 23            [ 6]  526 	inc	hl
   4B55 7E            [ 7]  527 	ld	a, (hl)
   4B56 DD 77 F5      [19]  528 	ld	-11 (ix), a
   4B59 23            [ 6]  529 	inc	hl
   4B5A 7E            [ 7]  530 	ld	a, (hl)
   4B5B DD 77 F6      [19]  531 	ld	-10 (ix), a
   4B5E 23            [ 6]  532 	inc	hl
   4B5F 7E            [ 7]  533 	ld	a, (hl)
   4B60 DD 77 F7      [19]  534 	ld	-9 (ix), a
   4B63 C5            [11]  535 	push	bc
   4B64 D5            [11]  536 	push	de
   4B65 DD 6E F6      [19]  537 	ld	l,-10 (ix)
   4B68 DD 66 F7      [19]  538 	ld	h,-9 (ix)
   4B6B E5            [11]  539 	push	hl
   4B6C DD 6E F4      [19]  540 	ld	l,-12 (ix)
   4B6F DD 66 F5      [19]  541 	ld	h,-11 (ix)
   4B72 E5            [11]  542 	push	hl
   4B73 DD 6E FC      [19]  543 	ld	l,-4 (ix)
   4B76 DD 66 FD      [19]  544 	ld	h,-3 (ix)
   4B79 E5            [11]  545 	push	hl
   4B7A DD 6E FA      [19]  546 	ld	l,-6 (ix)
   4B7D DD 66 FB      [19]  547 	ld	h,-5 (ix)
   4B80 E5            [11]  548 	push	hl
   4B81 CD C6 6A      [17]  549 	call	___fsgt
   4B84 F1            [10]  550 	pop	af
   4B85 F1            [10]  551 	pop	af
   4B86 F1            [10]  552 	pop	af
   4B87 F1            [10]  553 	pop	af
   4B88 D1            [10]  554 	pop	de
   4B89 C1            [10]  555 	pop	bc
   4B8A 7D            [ 4]  556 	ld	a, l
   4B8B B7            [ 4]  557 	or	a, a
   4B8C 28 11         [12]  558 	jr	Z,00104$
   4B8E DD 5E FE      [19]  559 	ld	e,-2 (ix)
   4B91 DD 56 FF      [19]  560 	ld	d,-1 (ix)
   4B94 21 00 00      [10]  561 	ld	hl, #0x0000
   4B97 39            [11]  562 	add	hl, sp
   4B98 01 04 00      [10]  563 	ld	bc, #0x0004
   4B9B ED B0         [21]  564 	ldir
   4B9D 18 42         [12]  565 	jr	00105$
   4B9F                     566 00104$:
                            567 ;src/entities/entities.c:143: else if (vel->vx < -vel->max_x) vel->vx=-vel->max_x;
   4B9F DD 7E F7      [19]  568 	ld	a, -9 (ix)
   4BA2 EE 80         [ 7]  569 	xor	a,#0x80
   4BA4 DD 77 F7      [19]  570 	ld	-9 (ix), a
   4BA7 DD 7E F4      [19]  571 	ld	a, -12 (ix)
   4BAA DD 77 F4      [19]  572 	ld	-12 (ix), a
   4BAD DD 7E F5      [19]  573 	ld	a, -11 (ix)
   4BB0 DD 77 F5      [19]  574 	ld	-11 (ix), a
   4BB3 DD 7E F6      [19]  575 	ld	a, -10 (ix)
   4BB6 DD 77 F6      [19]  576 	ld	-10 (ix), a
   4BB9 6F            [ 4]  577 	ld	l, a
   4BBA DD 66 F7      [19]  578 	ld	h,-9 (ix)
   4BBD E5            [11]  579 	push	hl
   4BBE DD 6E F4      [19]  580 	ld	l,-12 (ix)
   4BC1 DD 66 F5      [19]  581 	ld	h,-11 (ix)
   4BC4 E5            [11]  582 	push	hl
   4BC5 D5            [11]  583 	push	de
   4BC6 C5            [11]  584 	push	bc
   4BC7 CD C1 6B      [17]  585 	call	___fslt
   4BCA F1            [10]  586 	pop	af
   4BCB F1            [10]  587 	pop	af
   4BCC F1            [10]  588 	pop	af
   4BCD F1            [10]  589 	pop	af
   4BCE 7D            [ 4]  590 	ld	a, l
   4BCF B7            [ 4]  591 	or	a, a
   4BD0 28 0F         [12]  592 	jr	Z,00105$
   4BD2 DD 5E FE      [19]  593 	ld	e,-2 (ix)
   4BD5 DD 56 FF      [19]  594 	ld	d,-1 (ix)
   4BD8 21 00 00      [10]  595 	ld	hl, #0x0000
   4BDB 39            [11]  596 	add	hl, sp
   4BDC 01 04 00      [10]  597 	ld	bc, #0x0004
   4BDF ED B0         [21]  598 	ldir
   4BE1                     599 00105$:
                            600 ;src/entities/entities.c:136: vel->vy += ay;
   4BE1 DD 5E F8      [19]  601 	ld	e,-8 (ix)
   4BE4 DD 56 F9      [19]  602 	ld	d,-7 (ix)
   4BE7 21 00 00      [10]  603 	ld	hl, #0x0000
   4BEA 39            [11]  604 	add	hl, sp
   4BEB EB            [ 4]  605 	ex	de, hl
   4BEC 01 04 00      [10]  606 	ld	bc, #0x0004
   4BEF ED B0         [21]  607 	ldir
                            608 ;src/entities/entities.c:144: if      (vel->vy >  vel->max_y) vel->vy= vel->max_y;
   4BF1 DD 6E FE      [19]  609 	ld	l,-2 (ix)
   4BF4 DD 66 FF      [19]  610 	ld	h,-1 (ix)
   4BF7 11 14 00      [10]  611 	ld	de, #0x0014
   4BFA 19            [11]  612 	add	hl, de
   4BFB 4E            [ 7]  613 	ld	c, (hl)
   4BFC 23            [ 6]  614 	inc	hl
   4BFD 46            [ 7]  615 	ld	b, (hl)
   4BFE 23            [ 6]  616 	inc	hl
   4BFF 5E            [ 7]  617 	ld	e, (hl)
   4C00 23            [ 6]  618 	inc	hl
   4C01 56            [ 7]  619 	ld	d, (hl)
   4C02 C5            [11]  620 	push	bc
   4C03 D5            [11]  621 	push	de
   4C04 D5            [11]  622 	push	de
   4C05 C5            [11]  623 	push	bc
   4C06 DD 6E F6      [19]  624 	ld	l,-10 (ix)
   4C09 DD 66 F7      [19]  625 	ld	h,-9 (ix)
   4C0C E5            [11]  626 	push	hl
   4C0D DD 6E F4      [19]  627 	ld	l,-12 (ix)
   4C10 DD 66 F5      [19]  628 	ld	h,-11 (ix)
   4C13 E5            [11]  629 	push	hl
   4C14 CD C6 6A      [17]  630 	call	___fsgt
   4C17 F1            [10]  631 	pop	af
   4C18 F1            [10]  632 	pop	af
   4C19 F1            [10]  633 	pop	af
   4C1A F1            [10]  634 	pop	af
   4C1B D1            [10]  635 	pop	de
   4C1C C1            [10]  636 	pop	bc
   4C1D 7D            [ 4]  637 	ld	a, l
   4C1E B7            [ 4]  638 	or	a, a
   4C1F 28 0F         [12]  639 	jr	Z,00109$
   4C21 DD 6E F8      [19]  640 	ld	l,-8 (ix)
   4C24 DD 66 F9      [19]  641 	ld	h,-7 (ix)
   4C27 71            [ 7]  642 	ld	(hl), c
   4C28 23            [ 6]  643 	inc	hl
   4C29 70            [ 7]  644 	ld	(hl), b
   4C2A 23            [ 6]  645 	inc	hl
   4C2B 73            [ 7]  646 	ld	(hl), e
   4C2C 23            [ 6]  647 	inc	hl
   4C2D 72            [ 7]  648 	ld	(hl), d
   4C2E 18 30         [12]  649 	jr	00110$
   4C30                     650 00109$:
                            651 ;src/entities/entities.c:145: else if (vel->vy < -vel->max_y) vel->vy=-vel->max_y;
   4C30 7A            [ 4]  652 	ld	a, d
   4C31 EE 80         [ 7]  653 	xor	a,#0x80
   4C33 57            [ 4]  654 	ld	d, a
   4C34 C5            [11]  655 	push	bc
   4C35 D5            [11]  656 	push	de
   4C36 D5            [11]  657 	push	de
   4C37 C5            [11]  658 	push	bc
   4C38 DD 6E F6      [19]  659 	ld	l,-10 (ix)
   4C3B DD 66 F7      [19]  660 	ld	h,-9 (ix)
   4C3E E5            [11]  661 	push	hl
   4C3F DD 6E F4      [19]  662 	ld	l,-12 (ix)
   4C42 DD 66 F5      [19]  663 	ld	h,-11 (ix)
   4C45 E5            [11]  664 	push	hl
   4C46 CD C1 6B      [17]  665 	call	___fslt
   4C49 F1            [10]  666 	pop	af
   4C4A F1            [10]  667 	pop	af
   4C4B F1            [10]  668 	pop	af
   4C4C F1            [10]  669 	pop	af
   4C4D D1            [10]  670 	pop	de
   4C4E C1            [10]  671 	pop	bc
   4C4F 7D            [ 4]  672 	ld	a, l
   4C50 B7            [ 4]  673 	or	a, a
   4C51 28 0D         [12]  674 	jr	Z,00110$
   4C53 DD 6E F8      [19]  675 	ld	l,-8 (ix)
   4C56 DD 66 F9      [19]  676 	ld	h,-7 (ix)
   4C59 71            [ 7]  677 	ld	(hl), c
   4C5A 23            [ 6]  678 	inc	hl
   4C5B 70            [ 7]  679 	ld	(hl), b
   4C5C 23            [ 6]  680 	inc	hl
   4C5D 73            [ 7]  681 	ld	(hl), e
   4C5E 23            [ 6]  682 	inc	hl
   4C5F 72            [ 7]  683 	ld	(hl), d
   4C60                     684 00110$:
                            685 ;src/entities/entities.c:148: vel->acum_x += vel->vx;
   4C60 DD 7E FE      [19]  686 	ld	a, -2 (ix)
   4C63 C6 08         [ 7]  687 	add	a, #0x08
   4C65 DD 77 F4      [19]  688 	ld	-12 (ix), a
   4C68 DD 7E FF      [19]  689 	ld	a, -1 (ix)
   4C6B CE 00         [ 7]  690 	adc	a, #0x00
   4C6D DD 77 F5      [19]  691 	ld	-11 (ix), a
   4C70 D1            [10]  692 	pop	de
   4C71 D5            [11]  693 	push	de
   4C72 21 06 00      [10]  694 	ld	hl, #0x0006
   4C75 39            [11]  695 	add	hl, sp
   4C76 EB            [ 4]  696 	ex	de, hl
   4C77 01 04 00      [10]  697 	ld	bc, #0x0004
   4C7A ED B0         [21]  698 	ldir
   4C7C DD 6E FE      [19]  699 	ld	l,-2 (ix)
   4C7F DD 66 FF      [19]  700 	ld	h,-1 (ix)
   4C82 4E            [ 7]  701 	ld	c, (hl)
   4C83 23            [ 6]  702 	inc	hl
   4C84 46            [ 7]  703 	ld	b, (hl)
   4C85 23            [ 6]  704 	inc	hl
   4C86 5E            [ 7]  705 	ld	e, (hl)
   4C87 23            [ 6]  706 	inc	hl
   4C88 56            [ 7]  707 	ld	d, (hl)
   4C89 D5            [11]  708 	push	de
   4C8A C5            [11]  709 	push	bc
   4C8B DD 6E FC      [19]  710 	ld	l,-4 (ix)
   4C8E DD 66 FD      [19]  711 	ld	h,-3 (ix)
   4C91 E5            [11]  712 	push	hl
   4C92 DD 6E FA      [19]  713 	ld	l,-6 (ix)
   4C95 DD 66 FB      [19]  714 	ld	h,-5 (ix)
   4C98 E5            [11]  715 	push	hl
   4C99 CD BC 6C      [17]  716 	call	___fsadd
   4C9C F1            [10]  717 	pop	af
   4C9D F1            [10]  718 	pop	af
   4C9E F1            [10]  719 	pop	af
   4C9F F1            [10]  720 	pop	af
   4CA0 4D            [ 4]  721 	ld	c, l
   4CA1 44            [ 4]  722 	ld	b, h
   4CA2 E1            [10]  723 	pop	hl
   4CA3 E5            [11]  724 	push	hl
   4CA4 71            [ 7]  725 	ld	(hl), c
   4CA5 23            [ 6]  726 	inc	hl
   4CA6 70            [ 7]  727 	ld	(hl), b
   4CA7 23            [ 6]  728 	inc	hl
   4CA8 73            [ 7]  729 	ld	(hl), e
   4CA9 23            [ 6]  730 	inc	hl
   4CAA 72            [ 7]  731 	ld	(hl), d
                            732 ;src/entities/entities.c:149: vel->acum_y += vel->vy;
   4CAB DD 7E FE      [19]  733 	ld	a, -2 (ix)
   4CAE C6 0C         [ 7]  734 	add	a, #0x0c
   4CB0 DD 77 F4      [19]  735 	ld	-12 (ix), a
   4CB3 DD 7E FF      [19]  736 	ld	a, -1 (ix)
   4CB6 CE 00         [ 7]  737 	adc	a, #0x00
   4CB8 DD 77 F5      [19]  738 	ld	-11 (ix), a
   4CBB D1            [10]  739 	pop	de
   4CBC D5            [11]  740 	push	de
   4CBD 21 06 00      [10]  741 	ld	hl, #0x0006
   4CC0 39            [11]  742 	add	hl, sp
   4CC1 EB            [ 4]  743 	ex	de, hl
   4CC2 01 04 00      [10]  744 	ld	bc, #0x0004
   4CC5 ED B0         [21]  745 	ldir
   4CC7 DD 6E F8      [19]  746 	ld	l,-8 (ix)
   4CCA DD 66 F9      [19]  747 	ld	h,-7 (ix)
   4CCD 4E            [ 7]  748 	ld	c, (hl)
   4CCE 23            [ 6]  749 	inc	hl
   4CCF 46            [ 7]  750 	ld	b, (hl)
   4CD0 23            [ 6]  751 	inc	hl
   4CD1 5E            [ 7]  752 	ld	e, (hl)
   4CD2 23            [ 6]  753 	inc	hl
   4CD3 56            [ 7]  754 	ld	d, (hl)
   4CD4 D5            [11]  755 	push	de
   4CD5 C5            [11]  756 	push	bc
   4CD6 DD 6E FC      [19]  757 	ld	l,-4 (ix)
   4CD9 DD 66 FD      [19]  758 	ld	h,-3 (ix)
   4CDC E5            [11]  759 	push	hl
   4CDD DD 6E FA      [19]  760 	ld	l,-6 (ix)
   4CE0 DD 66 FB      [19]  761 	ld	h,-5 (ix)
   4CE3 E5            [11]  762 	push	hl
   4CE4 CD BC 6C      [17]  763 	call	___fsadd
   4CE7 F1            [10]  764 	pop	af
   4CE8 F1            [10]  765 	pop	af
   4CE9 F1            [10]  766 	pop	af
   4CEA F1            [10]  767 	pop	af
   4CEB 4D            [ 4]  768 	ld	c, l
   4CEC 44            [ 4]  769 	ld	b, h
   4CED E1            [10]  770 	pop	hl
   4CEE E5            [11]  771 	push	hl
   4CEF 71            [ 7]  772 	ld	(hl), c
   4CF0 23            [ 6]  773 	inc	hl
   4CF1 70            [ 7]  774 	ld	(hl), b
   4CF2 23            [ 6]  775 	inc	hl
   4CF3 73            [ 7]  776 	ld	(hl), e
   4CF4 23            [ 6]  777 	inc	hl
   4CF5 72            [ 7]  778 	ld	(hl), d
   4CF6 DD F9         [10]  779 	ld	sp, ix
   4CF8 DD E1         [14]  780 	pop	ix
   4CFA C9            [10]  781 	ret
                            782 ;src/entities/entities.c:156: void updateEntities(TEntity *logo, f32 ax, f32 ay) {
                            783 ;	---------------------------------
                            784 ; Function updateEntities
                            785 ; ---------------------------------
   4CFB                     786 _updateEntities::
   4CFB DD E5         [15]  787 	push	ix
   4CFD DD 21 00 00   [14]  788 	ld	ix,#0
   4D01 DD 39         [15]  789 	add	ix,sp
   4D03 21 F4 FF      [10]  790 	ld	hl, #-12
   4D06 39            [11]  791 	add	hl, sp
   4D07 F9            [ 6]  792 	ld	sp, hl
                            793 ;src/entities/entities.c:158: i8 dx=0, dy=0;
   4D08 DD 36 F5 00   [19]  794 	ld	-11 (ix), #0x00
   4D0C DD 36 F4 00   [19]  795 	ld	-12 (ix), #0x00
                            796 ;src/entities/entities.c:165: if      (logo->vel.acum_x > 1 ) { dx =  1; logo->vel.acum_x-=1.0; }
   4D10 DD 7E 04      [19]  797 	ld	a, 4 (ix)
   4D13 DD 77 F6      [19]  798 	ld	-10 (ix), a
   4D16 DD 7E 05      [19]  799 	ld	a, 5 (ix)
   4D19 DD 77 F7      [19]  800 	ld	-9 (ix), a
   4D1C DD 7E F6      [19]  801 	ld	a, -10 (ix)
   4D1F C6 08         [ 7]  802 	add	a, #0x08
   4D21 DD 77 F8      [19]  803 	ld	-8 (ix), a
   4D24 DD 7E F7      [19]  804 	ld	a, -9 (ix)
   4D27 CE 00         [ 7]  805 	adc	a, #0x00
   4D29 DD 77 F9      [19]  806 	ld	-7 (ix), a
   4D2C DD 7E F6      [19]  807 	ld	a, -10 (ix)
   4D2F C6 10         [ 7]  808 	add	a, #0x10
   4D31 DD 77 FA      [19]  809 	ld	-6 (ix), a
   4D34 DD 7E F7      [19]  810 	ld	a, -9 (ix)
   4D37 CE 00         [ 7]  811 	adc	a, #0x00
   4D39 DD 77 FB      [19]  812 	ld	-5 (ix), a
   4D3C DD 5E FA      [19]  813 	ld	e,-6 (ix)
   4D3F DD 56 FB      [19]  814 	ld	d,-5 (ix)
   4D42 21 08 00      [10]  815 	ld	hl, #0x0008
   4D45 39            [11]  816 	add	hl, sp
   4D46 EB            [ 4]  817 	ex	de, hl
   4D47 01 04 00      [10]  818 	ld	bc, #0x0004
   4D4A ED B0         [21]  819 	ldir
   4D4C 21 80 3F      [10]  820 	ld	hl, #0x3f80
   4D4F E5            [11]  821 	push	hl
   4D50 21 00 00      [10]  822 	ld	hl, #0x0000
   4D53 E5            [11]  823 	push	hl
   4D54 DD 6E FE      [19]  824 	ld	l,-2 (ix)
   4D57 DD 66 FF      [19]  825 	ld	h,-1 (ix)
   4D5A E5            [11]  826 	push	hl
   4D5B DD 6E FC      [19]  827 	ld	l,-4 (ix)
   4D5E DD 66 FD      [19]  828 	ld	h,-3 (ix)
   4D61 E5            [11]  829 	push	hl
   4D62 CD C6 6A      [17]  830 	call	___fsgt
   4D65 F1            [10]  831 	pop	af
   4D66 F1            [10]  832 	pop	af
   4D67 F1            [10]  833 	pop	af
   4D68 F1            [10]  834 	pop	af
   4D69 7D            [ 4]  835 	ld	a, l
   4D6A B7            [ 4]  836 	or	a, a
   4D6B 28 32         [12]  837 	jr	Z,00104$
   4D6D DD 36 F5 01   [19]  838 	ld	-11 (ix), #0x01
   4D71 21 80 3F      [10]  839 	ld	hl, #0x3f80
   4D74 E5            [11]  840 	push	hl
   4D75 21 00 00      [10]  841 	ld	hl, #0x0000
   4D78 E5            [11]  842 	push	hl
   4D79 DD 6E FE      [19]  843 	ld	l,-2 (ix)
   4D7C DD 66 FF      [19]  844 	ld	h,-1 (ix)
   4D7F E5            [11]  845 	push	hl
   4D80 DD 6E FC      [19]  846 	ld	l,-4 (ix)
   4D83 DD 66 FD      [19]  847 	ld	h,-3 (ix)
   4D86 E5            [11]  848 	push	hl
   4D87 CD 2C 67      [17]  849 	call	___fssub
   4D8A F1            [10]  850 	pop	af
   4D8B F1            [10]  851 	pop	af
   4D8C F1            [10]  852 	pop	af
   4D8D F1            [10]  853 	pop	af
   4D8E 4D            [ 4]  854 	ld	c, l
   4D8F 44            [ 4]  855 	ld	b, h
   4D90 DD 6E FA      [19]  856 	ld	l,-6 (ix)
   4D93 DD 66 FB      [19]  857 	ld	h,-5 (ix)
   4D96 71            [ 7]  858 	ld	(hl), c
   4D97 23            [ 6]  859 	inc	hl
   4D98 70            [ 7]  860 	ld	(hl), b
   4D99 23            [ 6]  861 	inc	hl
   4D9A 73            [ 7]  862 	ld	(hl), e
   4D9B 23            [ 6]  863 	inc	hl
   4D9C 72            [ 7]  864 	ld	(hl), d
   4D9D 18 51         [12]  865 	jr	00105$
   4D9F                     866 00104$:
                            867 ;src/entities/entities.c:166: else if (logo->vel.acum_x < -1) { dx = -1; logo->vel.acum_x+=1.0; }
   4D9F 21 80 BF      [10]  868 	ld	hl, #0xbf80
   4DA2 E5            [11]  869 	push	hl
   4DA3 21 00 00      [10]  870 	ld	hl, #0x0000
   4DA6 E5            [11]  871 	push	hl
   4DA7 DD 6E FE      [19]  872 	ld	l,-2 (ix)
   4DAA DD 66 FF      [19]  873 	ld	h,-1 (ix)
   4DAD E5            [11]  874 	push	hl
   4DAE DD 6E FC      [19]  875 	ld	l,-4 (ix)
   4DB1 DD 66 FD      [19]  876 	ld	h,-3 (ix)
   4DB4 E5            [11]  877 	push	hl
   4DB5 CD C1 6B      [17]  878 	call	___fslt
   4DB8 F1            [10]  879 	pop	af
   4DB9 F1            [10]  880 	pop	af
   4DBA F1            [10]  881 	pop	af
   4DBB F1            [10]  882 	pop	af
   4DBC 7D            [ 4]  883 	ld	a, l
   4DBD B7            [ 4]  884 	or	a, a
   4DBE 28 30         [12]  885 	jr	Z,00105$
   4DC0 DD 36 F5 FF   [19]  886 	ld	-11 (ix), #0xff
   4DC4 21 80 3F      [10]  887 	ld	hl, #0x3f80
   4DC7 E5            [11]  888 	push	hl
   4DC8 21 00 00      [10]  889 	ld	hl, #0x0000
   4DCB E5            [11]  890 	push	hl
   4DCC DD 6E FE      [19]  891 	ld	l,-2 (ix)
   4DCF DD 66 FF      [19]  892 	ld	h,-1 (ix)
   4DD2 E5            [11]  893 	push	hl
   4DD3 DD 6E FC      [19]  894 	ld	l,-4 (ix)
   4DD6 DD 66 FD      [19]  895 	ld	h,-3 (ix)
   4DD9 E5            [11]  896 	push	hl
   4DDA CD BC 6C      [17]  897 	call	___fsadd
   4DDD F1            [10]  898 	pop	af
   4DDE F1            [10]  899 	pop	af
   4DDF F1            [10]  900 	pop	af
   4DE0 F1            [10]  901 	pop	af
   4DE1 4D            [ 4]  902 	ld	c, l
   4DE2 44            [ 4]  903 	ld	b, h
   4DE3 DD 6E FA      [19]  904 	ld	l,-6 (ix)
   4DE6 DD 66 FB      [19]  905 	ld	h,-5 (ix)
   4DE9 71            [ 7]  906 	ld	(hl), c
   4DEA 23            [ 6]  907 	inc	hl
   4DEB 70            [ 7]  908 	ld	(hl), b
   4DEC 23            [ 6]  909 	inc	hl
   4DED 73            [ 7]  910 	ld	(hl), e
   4DEE 23            [ 6]  911 	inc	hl
   4DEF 72            [ 7]  912 	ld	(hl), d
   4DF0                     913 00105$:
                            914 ;src/entities/entities.c:167: if      (logo->vel.acum_y > 1 ) { dy =  1; logo->vel.acum_y-=1.0; }
   4DF0 DD 7E F6      [19]  915 	ld	a, -10 (ix)
   4DF3 C6 14         [ 7]  916 	add	a, #0x14
   4DF5 DD 77 FC      [19]  917 	ld	-4 (ix), a
   4DF8 DD 7E F7      [19]  918 	ld	a, -9 (ix)
   4DFB CE 00         [ 7]  919 	adc	a, #0x00
   4DFD DD 77 FD      [19]  920 	ld	-3 (ix), a
   4E00 DD 6E FC      [19]  921 	ld	l,-4 (ix)
   4E03 DD 66 FD      [19]  922 	ld	h,-3 (ix)
   4E06 4E            [ 7]  923 	ld	c, (hl)
   4E07 23            [ 6]  924 	inc	hl
   4E08 46            [ 7]  925 	ld	b, (hl)
   4E09 23            [ 6]  926 	inc	hl
   4E0A 5E            [ 7]  927 	ld	e, (hl)
   4E0B 23            [ 6]  928 	inc	hl
   4E0C 56            [ 7]  929 	ld	d, (hl)
   4E0D C5            [11]  930 	push	bc
   4E0E D5            [11]  931 	push	de
   4E0F 21 80 3F      [10]  932 	ld	hl, #0x3f80
   4E12 E5            [11]  933 	push	hl
   4E13 21 00 00      [10]  934 	ld	hl, #0x0000
   4E16 E5            [11]  935 	push	hl
   4E17 D5            [11]  936 	push	de
   4E18 C5            [11]  937 	push	bc
   4E19 CD C6 6A      [17]  938 	call	___fsgt
   4E1C F1            [10]  939 	pop	af
   4E1D F1            [10]  940 	pop	af
   4E1E F1            [10]  941 	pop	af
   4E1F F1            [10]  942 	pop	af
   4E20 D1            [10]  943 	pop	de
   4E21 C1            [10]  944 	pop	bc
   4E22 7D            [ 4]  945 	ld	a, l
   4E23 B7            [ 4]  946 	or	a, a
   4E24 28 26         [12]  947 	jr	Z,00109$
   4E26 DD 36 F4 01   [19]  948 	ld	-12 (ix), #0x01
   4E2A 21 80 3F      [10]  949 	ld	hl, #0x3f80
   4E2D E5            [11]  950 	push	hl
   4E2E 21 00 00      [10]  951 	ld	hl, #0x0000
   4E31 E5            [11]  952 	push	hl
   4E32 D5            [11]  953 	push	de
   4E33 C5            [11]  954 	push	bc
   4E34 CD 2C 67      [17]  955 	call	___fssub
   4E37 F1            [10]  956 	pop	af
   4E38 F1            [10]  957 	pop	af
   4E39 F1            [10]  958 	pop	af
   4E3A F1            [10]  959 	pop	af
   4E3B 4D            [ 4]  960 	ld	c, l
   4E3C 44            [ 4]  961 	ld	b, h
   4E3D DD 6E FC      [19]  962 	ld	l,-4 (ix)
   4E40 DD 66 FD      [19]  963 	ld	h,-3 (ix)
   4E43 71            [ 7]  964 	ld	(hl), c
   4E44 23            [ 6]  965 	inc	hl
   4E45 70            [ 7]  966 	ld	(hl), b
   4E46 23            [ 6]  967 	inc	hl
   4E47 73            [ 7]  968 	ld	(hl), e
   4E48 23            [ 6]  969 	inc	hl
   4E49 72            [ 7]  970 	ld	(hl), d
   4E4A 18 3D         [12]  971 	jr	00110$
   4E4C                     972 00109$:
                            973 ;src/entities/entities.c:168: else if (logo->vel.acum_y < -1) { dy = -1; logo->vel.acum_y+=1.0; }
   4E4C C5            [11]  974 	push	bc
   4E4D D5            [11]  975 	push	de
   4E4E 21 80 BF      [10]  976 	ld	hl, #0xbf80
   4E51 E5            [11]  977 	push	hl
   4E52 21 00 00      [10]  978 	ld	hl, #0x0000
   4E55 E5            [11]  979 	push	hl
   4E56 D5            [11]  980 	push	de
   4E57 C5            [11]  981 	push	bc
   4E58 CD C1 6B      [17]  982 	call	___fslt
   4E5B F1            [10]  983 	pop	af
   4E5C F1            [10]  984 	pop	af
   4E5D F1            [10]  985 	pop	af
   4E5E F1            [10]  986 	pop	af
   4E5F D1            [10]  987 	pop	de
   4E60 C1            [10]  988 	pop	bc
   4E61 7D            [ 4]  989 	ld	a, l
   4E62 B7            [ 4]  990 	or	a, a
   4E63 28 24         [12]  991 	jr	Z,00110$
   4E65 DD 36 F4 FF   [19]  992 	ld	-12 (ix), #0xff
   4E69 21 80 3F      [10]  993 	ld	hl, #0x3f80
   4E6C E5            [11]  994 	push	hl
   4E6D 21 00 00      [10]  995 	ld	hl, #0x0000
   4E70 E5            [11]  996 	push	hl
   4E71 D5            [11]  997 	push	de
   4E72 C5            [11]  998 	push	bc
   4E73 CD BC 6C      [17]  999 	call	___fsadd
   4E76 F1            [10] 1000 	pop	af
   4E77 F1            [10] 1001 	pop	af
   4E78 F1            [10] 1002 	pop	af
   4E79 F1            [10] 1003 	pop	af
   4E7A 4D            [ 4] 1004 	ld	c, l
   4E7B 44            [ 4] 1005 	ld	b, h
   4E7C DD 6E FC      [19] 1006 	ld	l,-4 (ix)
   4E7F DD 66 FD      [19] 1007 	ld	h,-3 (ix)
   4E82 71            [ 7] 1008 	ld	(hl), c
   4E83 23            [ 6] 1009 	inc	hl
   4E84 70            [ 7] 1010 	ld	(hl), b
   4E85 23            [ 6] 1011 	inc	hl
   4E86 73            [ 7] 1012 	ld	(hl), e
   4E87 23            [ 6] 1013 	inc	hl
   4E88 72            [ 7] 1014 	ld	(hl), d
   4E89                    1015 00110$:
                           1016 ;src/entities/entities.c:173: if (moveEntityX(logo, dx,  80) ) {
   4E89 3E 50         [ 7] 1017 	ld	a, #0x50
   4E8B F5            [11] 1018 	push	af
   4E8C 33            [ 6] 1019 	inc	sp
   4E8D DD 7E F5      [19] 1020 	ld	a, -11 (ix)
   4E90 F5            [11] 1021 	push	af
   4E91 33            [ 6] 1022 	inc	sp
   4E92 DD 6E F6      [19] 1023 	ld	l,-10 (ix)
   4E95 DD 66 F7      [19] 1024 	ld	h,-9 (ix)
   4E98 E5            [11] 1025 	push	hl
   4E99 CD 36 48      [17] 1026 	call	_moveEntityX
   4E9C F1            [10] 1027 	pop	af
   4E9D F1            [10] 1028 	pop	af
   4E9E 7D            [ 4] 1029 	ld	a, l
   4E9F B7            [ 4] 1030 	or	a, a
   4EA0 28 30         [12] 1031 	jr	Z,00112$
                           1032 ;src/entities/entities.c:174: logo->vel.vx = -logo->vel.vx*bounceCoefficient;
   4EA2 DD 6E F8      [19] 1033 	ld	l,-8 (ix)
   4EA5 DD 66 F9      [19] 1034 	ld	h,-7 (ix)
   4EA8 4E            [ 7] 1035 	ld	c, (hl)
   4EA9 23            [ 6] 1036 	inc	hl
   4EAA 46            [ 7] 1037 	ld	b, (hl)
   4EAB 23            [ 6] 1038 	inc	hl
   4EAC 5E            [ 7] 1039 	ld	e, (hl)
   4EAD 23            [ 6] 1040 	inc	hl
   4EAE 7E            [ 7] 1041 	ld	a, (hl)
   4EAF EE 80         [ 7] 1042 	xor	a,#0x80
   4EB1 57            [ 4] 1043 	ld	d, a
   4EB2 21 7D 3F      [10] 1044 	ld	hl, #0x3f7d
   4EB5 E5            [11] 1045 	push	hl
   4EB6 21 A4 70      [10] 1046 	ld	hl, #0x70a4
   4EB9 E5            [11] 1047 	push	hl
   4EBA D5            [11] 1048 	push	de
   4EBB C5            [11] 1049 	push	bc
   4EBC CD 61 67      [17] 1050 	call	___fsmul
   4EBF F1            [10] 1051 	pop	af
   4EC0 F1            [10] 1052 	pop	af
   4EC1 F1            [10] 1053 	pop	af
   4EC2 F1            [10] 1054 	pop	af
   4EC3 4D            [ 4] 1055 	ld	c, l
   4EC4 44            [ 4] 1056 	ld	b, h
   4EC5 DD 6E F8      [19] 1057 	ld	l,-8 (ix)
   4EC8 DD 66 F9      [19] 1058 	ld	h,-7 (ix)
   4ECB 71            [ 7] 1059 	ld	(hl), c
   4ECC 23            [ 6] 1060 	inc	hl
   4ECD 70            [ 7] 1061 	ld	(hl), b
   4ECE 23            [ 6] 1062 	inc	hl
   4ECF 73            [ 7] 1063 	ld	(hl), e
   4ED0 23            [ 6] 1064 	inc	hl
   4ED1 72            [ 7] 1065 	ld	(hl), d
   4ED2                    1066 00112$:
                           1067 ;src/entities/entities.c:176: if (moveEntityY(logo, dy, 100) ) {
   4ED2 3E 64         [ 7] 1068 	ld	a, #0x64
   4ED4 F5            [11] 1069 	push	af
   4ED5 33            [ 6] 1070 	inc	sp
   4ED6 DD 7E F4      [19] 1071 	ld	a, -12 (ix)
   4ED9 F5            [11] 1072 	push	af
   4EDA 33            [ 6] 1073 	inc	sp
   4EDB DD 6E 04      [19] 1074 	ld	l,4 (ix)
   4EDE DD 66 05      [19] 1075 	ld	h,5 (ix)
   4EE1 E5            [11] 1076 	push	hl
   4EE2 CD 83 49      [17] 1077 	call	_moveEntityY
   4EE5 F1            [10] 1078 	pop	af
   4EE6 F1            [10] 1079 	pop	af
   4EE7 7D            [ 4] 1080 	ld	a, l
   4EE8 B7            [ 4] 1081 	or	a, a
   4EE9 28 40         [12] 1082 	jr	Z,00115$
                           1083 ;src/entities/entities.c:177: logo->vel.vy = -logo->vel.vy*bounceCoefficient;
   4EEB DD 7E F6      [19] 1084 	ld	a, -10 (ix)
   4EEE C6 0C         [ 7] 1085 	add	a, #0x0c
   4EF0 DD 77 FC      [19] 1086 	ld	-4 (ix), a
   4EF3 DD 7E F7      [19] 1087 	ld	a, -9 (ix)
   4EF6 CE 00         [ 7] 1088 	adc	a, #0x00
   4EF8 DD 77 FD      [19] 1089 	ld	-3 (ix), a
   4EFB DD 6E FC      [19] 1090 	ld	l,-4 (ix)
   4EFE DD 66 FD      [19] 1091 	ld	h,-3 (ix)
   4F01 4E            [ 7] 1092 	ld	c, (hl)
   4F02 23            [ 6] 1093 	inc	hl
   4F03 46            [ 7] 1094 	ld	b, (hl)
   4F04 23            [ 6] 1095 	inc	hl
   4F05 5E            [ 7] 1096 	ld	e, (hl)
   4F06 23            [ 6] 1097 	inc	hl
   4F07 7E            [ 7] 1098 	ld	a, (hl)
   4F08 EE 80         [ 7] 1099 	xor	a,#0x80
   4F0A 57            [ 4] 1100 	ld	d, a
   4F0B 21 7D 3F      [10] 1101 	ld	hl, #0x3f7d
   4F0E E5            [11] 1102 	push	hl
   4F0F 21 A4 70      [10] 1103 	ld	hl, #0x70a4
   4F12 E5            [11] 1104 	push	hl
   4F13 D5            [11] 1105 	push	de
   4F14 C5            [11] 1106 	push	bc
   4F15 CD 61 67      [17] 1107 	call	___fsmul
   4F18 F1            [10] 1108 	pop	af
   4F19 F1            [10] 1109 	pop	af
   4F1A F1            [10] 1110 	pop	af
   4F1B F1            [10] 1111 	pop	af
   4F1C 4D            [ 4] 1112 	ld	c, l
   4F1D 44            [ 4] 1113 	ld	b, h
   4F1E DD 6E FC      [19] 1114 	ld	l,-4 (ix)
   4F21 DD 66 FD      [19] 1115 	ld	h,-3 (ix)
   4F24 71            [ 7] 1116 	ld	(hl), c
   4F25 23            [ 6] 1117 	inc	hl
   4F26 70            [ 7] 1118 	ld	(hl), b
   4F27 23            [ 6] 1119 	inc	hl
   4F28 73            [ 7] 1120 	ld	(hl), e
   4F29 23            [ 6] 1121 	inc	hl
   4F2A 72            [ 7] 1122 	ld	(hl), d
   4F2B                    1123 00115$:
   4F2B DD F9         [10] 1124 	ld	sp, ix
   4F2D DD E1         [14] 1125 	pop	ix
   4F2F C9            [10] 1126 	ret
                           1127 	.area _CODE
                           1128 	.area _INITIALIZER
                           1129 	.area _CABS (ABS)
