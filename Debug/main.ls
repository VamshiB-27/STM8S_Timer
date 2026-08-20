   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.13.3 - 22 May 2025
   3                     ; Generator (Limited) V4.6.5 - 22 May 2025
  14                     	bsct
  15  0000               _milli_sec:
  16  0000 0000          	dc.w	0
  17  0002               _PA_ODR:
  18  0002 5000          	dc.w	20480
  19  0004               _PB_ODR:
  20  0004 5005          	dc.w	20485
  21  0006               _PC_ODR:
  22  0006 500a          	dc.w	20490
  23  0008               _PD_ODR:
  24  0008 500f          	dc.w	20495
  25  000a               _PA_DDR:
  26  000a 5002          	dc.w	20482
  27  000c               _PB_DDR:
  28  000c 5007          	dc.w	20487
  29  000e               _PC_DDR:
  30  000e 500c          	dc.w	20492
  31  0010               _PD_DDR:
  32  0010 5011          	dc.w	20497
  33  0012               _PA_CR1:
  34  0012 5003          	dc.w	20483
  35  0014               _PB_CR1:
  36  0014 5008          	dc.w	20488
  37  0016               _PC_CR1:
  38  0016 500d          	dc.w	20493
  39  0018               _PD_CR1:
  40  0018 5012          	dc.w	20498
  41  001a               _PA_CR2:
  42  001a 5004          	dc.w	20484
  43  001c               _PB_CR2:
  44  001c 5009          	dc.w	20489
  45  001e               _PC_CR2:
  46  001e 500e          	dc.w	20494
  47  0020               _PD_CR2:
  48  0020 5013          	dc.w	20499
  49  0022               _PA_IDR:
  50  0022 5001          	dc.w	20481
  51  0024               _EXTI_CR1:
  52  0024 50a0          	dc.w	20640
  53  0026               _TIM4_CR1:
  54  0026 5340          	dc.w	21312
  55  0028               _TIM4_IER:
  56  0028 5343          	dc.w	21315
  57  002a               _TIM4_SR:
  58  002a 5344          	dc.w	21316
  59  002c               _TIM4_EGR:
  60  002c 5345          	dc.w	21317
  61  002e               _TIM4_CNTR:
  62  002e 5346          	dc.w	21318
  63  0030               _TIM4_PSCR:
  64  0030 5347          	dc.w	21319
  65  0032               _TIM4_ARR:
  66  0032 5348          	dc.w	21320
  67  0034               _CLK_CKDIVR:
  68  0034 50c6          	dc.w	20678
 109                     ; 67 void main(void){
 111                     	switch	.text
 112  0000               _main:
 116                     ; 76 	(*CLK_CKDIVR)=0x00;
 118  0000 923f34        	clr	[_CLK_CKDIVR.w]
 119                     ; 79 	(*TIM4_PSCR)=(*TIM4_PSCR)|(1<<0)|(1<<1)|(1<<2);         // 111 16Mhz/128 = 125Khz
 121  0003 92c630        	ld	a,[_TIM4_PSCR.w]
 122  0006 aa01          	or	a,#1
 123  0008 aa02          	or	a,#2
 124  000a aa04          	or	a,#4
 125  000c 92c730        	ld	[_TIM4_PSCR.w],a
 126                     ; 82 	(*TIM4_ARR)=(125-1);          // reload value (1 milli second)
 128  000f a67c          	ld	a,#124
 129  0011 92c732        	ld	[_TIM4_ARR.w],a
 130                     ; 85 	(*TIM4_CR1)&=~(1<<1);         // update/interrupt/events enable
 132  0014 92c626        	ld	a,[_TIM4_CR1.w]
 133  0017 a4fd          	and	a,#253
 134  0019 92c726        	ld	[_TIM4_CR1.w],a
 135                     ; 86 	(*TIM4_CR1)|=(1<<2);          // interrupts only when the timer naturally overflows.
 137  001c 92c626        	ld	a,[_TIM4_CR1.w]
 138  001f aa04          	or	a,#4
 139  0021 92c726        	ld	[_TIM4_CR1.w],a
 140                     ; 87 	(*TIM4_CR1)&=~(1<<3);          // one pulse mode off
 142  0024 92c626        	ld	a,[_TIM4_CR1.w]
 143  0027 a4f7          	and	a,#247
 144  0029 92c726        	ld	[_TIM4_CR1.w],a
 145                     ; 88 	(*TIM4_CR1)&=~(1<<7);          //ARR value once during initialization and never change it. So buffering isn't needed.
 147  002c 92c626        	ld	a,[_TIM4_CR1.w]
 148  002f a47f          	and	a,#127
 149  0031 92c726        	ld	[_TIM4_CR1.w],a
 150                     ; 90 	(*TIM4_IER)|=(1<<0);          // Update interrupt enabled
 152  0034 92c628        	ld	a,[_TIM4_IER.w]
 153  0037 aa01          	or	a,#1
 154  0039 92c728        	ld	[_TIM4_IER.w],a
 155                     ; 92 	(*TIM4_CNTR)=0;               //initialize counter with 0
 157  003c 923f2e        	clr	[_TIM4_CNTR.w]
 158                     ; 94 	(*TIM4_EGR)|=(1<<0);          // timer ensures the timer starts with the new prescaler and ARR
 160  003f 92c62c        	ld	a,[_TIM4_EGR.w]
 161  0042 aa01          	or	a,#1
 162  0044 92c72c        	ld	[_TIM4_EGR.w],a
 163                     ; 97 	(*TIM4_CR1)|=(1<<0);          // enable counter
 165  0047 92c626        	ld	a,[_TIM4_CR1.w]
 166  004a aa01          	or	a,#1
 167  004c 92c726        	ld	[_TIM4_CR1.w],a
 168                     ; 101 	(*PD_ODR)|=(1<<4);                                        // initizing PD4 as high
 170  004f 92c608        	ld	a,[_PD_ODR.w]
 171  0052 aa10          	or	a,#16
 172  0054 92c708        	ld	[_PD_ODR.w],a
 173                     ; 103 	(*PD_DDR)|=(1<<4);                                        // Set PD4 as Output
 175  0057 92c610        	ld	a,[_PD_DDR.w]
 176  005a aa10          	or	a,#16
 177  005c 92c710        	ld	[_PD_DDR.w],a
 178                     ; 105 	(*PD_CR1)|=(1<<4);                                        // Set PD4 as Push Pull
 180  005f 92c618        	ld	a,[_PD_CR1.w]
 181  0062 aa10          	or	a,#16
 182  0064 92c718        	ld	[_PD_CR1.w],a
 183                     ; 107 	(*PD_CR2)|=(1<<4);                                        // Set PD4 as Fast
 185  0067 92c620        	ld	a,[_PD_CR2.w]
 186  006a aa10          	or	a,#16
 187  006c 92c720        	ld	[_PD_CR2.w],a
 188                     ; 112 	_asm("rim");
 191  006f 9a            rim
 193  0070               L12:
 195  0070 20fe          	jra	L12
 221                     ; 120 void TIM4_Update_ISR(void)
 221                     ; 121 {
 223                     	switch	.text
 224  0072               f_TIM4_Update_ISR:
 228                     ; 123 	(*TIM4_SR) &= ~(1<<0);
 230  0072 92c62a        	ld	a,[_TIM4_SR.w]
 231  0075 a4fe          	and	a,#254
 232  0077 92c72a        	ld	[_TIM4_SR.w],a
 233                     ; 126 	milli_sec++;
 235  007a be00          	ldw	x,_milli_sec
 236  007c 1c0001        	addw	x,#1
 237  007f bf00          	ldw	_milli_sec,x
 238                     ; 129 	if(milli_sec>=1000){
 240  0081 9c            	rvf
 241  0082 be00          	ldw	x,_milli_sec
 242  0084 a303e8        	cpw	x,#1000
 243  0087 2f0b          	jrslt	L53
 244                     ; 130 		(*PD_ODR)=(*PD_ODR)^(1<<4);
 246  0089 92c608        	ld	a,[_PD_ODR.w]
 247  008c a810          	xor	a,#16
 248  008e 92c708        	ld	[_PD_ODR.w],a
 249                     ; 131 		milli_sec=0;
 251  0091 5f            	clrw	x
 252  0092 bf00          	ldw	_milli_sec,x
 253  0094               L53:
 254                     ; 133 }
 257  0094 80            	iret
 540                     	xdef	f_TIM4_Update_ISR
 541                     	xdef	_main
 542                     	xdef	_CLK_CKDIVR
 543                     	xdef	_TIM4_ARR
 544                     	xdef	_TIM4_PSCR
 545                     	xdef	_TIM4_CNTR
 546                     	xdef	_TIM4_EGR
 547                     	xdef	_TIM4_SR
 548                     	xdef	_TIM4_IER
 549                     	xdef	_TIM4_CR1
 550                     	xdef	_EXTI_CR1
 551                     	xdef	_PA_IDR
 552                     	xdef	_PD_CR2
 553                     	xdef	_PC_CR2
 554                     	xdef	_PB_CR2
 555                     	xdef	_PA_CR2
 556                     	xdef	_PD_CR1
 557                     	xdef	_PC_CR1
 558                     	xdef	_PB_CR1
 559                     	xdef	_PA_CR1
 560                     	xdef	_PD_DDR
 561                     	xdef	_PC_DDR
 562                     	xdef	_PB_DDR
 563                     	xdef	_PA_DDR
 564                     	xdef	_PD_ODR
 565                     	xdef	_PC_ODR
 566                     	xdef	_PB_ODR
 567                     	xdef	_PA_ODR
 568                     	xdef	_milli_sec
 587                     	end
