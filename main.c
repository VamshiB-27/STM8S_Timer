
/* MAIN.C file
 * 
 * Copyright (c) 2002-2005 STMicroelectronics
 */
 
// Variable Declaration
volatile int milli_sec=0;
 
// STM8 is 8 bit so char is  1 Byte = 8bits so use char

volatile unsigned char * PA_ODR=(unsigned char *)0x5000;  // Port A Output Data Register to High and low output ports
volatile unsigned char * PB_ODR=(unsigned char *)0x5005;  // Port B
volatile unsigned char * PC_ODR=(unsigned char *)0x500A;  // Port C
volatile unsigned char * PD_ODR=(unsigned char *)0x500F;  // Port D

volatile unsigned char * PA_DDR=(unsigned char *)0x5002;  // Port A Data Direction Register to set output(1)/input(0)
volatile unsigned char * PB_DDR=(unsigned char *)0x5007;  // Port B
volatile unsigned char * PC_DDR=(unsigned char *)0x500C;  // Port C
volatile unsigned char * PD_DDR=(unsigned char *)0x5011;  // Port D

volatile unsigned char * PA_CR1=(unsigned char *)0x5003;  // Port A
volatile unsigned char * PB_CR1=(unsigned char *)0x5008;  // Port B
volatile unsigned char * PC_CR1=(unsigned char *)0x500D;  // Port C
volatile unsigned char * PD_CR1=(unsigned char *)0x5012;  // Port D

/*Port A Control Register 1 
	To define push pull(1)/open drain(0) for Ouput
	To define floating(0)/pull-up(1) for Input */

volatile unsigned char * PA_CR2=(unsigned char *)0x5004;  // Port A
volatile unsigned char * PB_CR2=(unsigned char *)0x5009;  // Port B
volatile unsigned char * PC_CR2=(unsigned char *)0x500E;  // Port C
volatile unsigned char * PD_CR2=(unsigned char *)0x5013;  // Port D

/*Port A Control Register 2 
	To define slow(0)/fast(1) for Ouput
	To define Interrupt enable(1)/disable(0) for Input*/

volatile unsigned char * PA_IDR=(unsigned char *)0x5001;  // Port A

volatile unsigned char * EXTI_CR1=(unsigned char *)0x50A0;  

/*PDIS[1:0] PCIS[1:0] PBIS[1:0] PAIS[1:0]
  port D(2bit)C(2bit)B(2bit)A(2bit)
  00: Falling edge and low level
	01: Rising edge only
	10: Falling edge only
	11: Rising and falling edge*/
	
// Timer 4
volatile unsigned char * TIM4_CR1 =(unsigned char *)0x5340;
volatile unsigned char * TIM4_IER =(unsigned char *)0x5343;
volatile unsigned char * TIM4_SR  =(unsigned char *)0x5344;
volatile unsigned char * TIM4_EGR =(unsigned char *)0x5345;
volatile unsigned char * TIM4_CNTR=(unsigned char *)0x5346;
volatile unsigned char * TIM4_PSCR=(unsigned char *)0x5347;
volatile unsigned char * TIM4_ARR =(unsigned char *)0x5348;

// CPU Clock
volatile unsigned char * CLK_CKDIVR =(unsigned char *)0x50C6;

// Function declaration



void main(void){
	
	// Declaration

	/*Initallze and Setup*/
	
	// Clock 
	
	// CPU Clock for 2MHZ to 16MHZ
	(*CLK_CKDIVR)=0x00;
	
	/* 1st step up everything then start counter*/
	(*TIM4_PSCR)=(*TIM4_PSCR)|(1<<0)|(1<<1)|(1<<2);         // 111 16Mhz/128 = 125Khz
	
	/*TIM4_ARR (Auto-Reload Register) = Upper Limit of the Counter*/
	(*TIM4_ARR)=(125-1);          // reload value (1 milli second)
	

	(*TIM4_CR1)&=~(1<<1);         // update/interrupt/events enable
	(*TIM4_CR1)|=(1<<2);          // interrupts only when the timer naturally overflows.
	(*TIM4_CR1)&=~(1<<3);          // one pulse mode off
	(*TIM4_CR1)&=~(1<<7);          //ARR value once during initialization and never change it. So buffering isn't needed.

	(*TIM4_IER)|=(1<<0);          // Update interrupt enabled

	(*TIM4_CNTR)=0;               //initialize counter with 0
	
	(*TIM4_EGR)|=(1<<0);          // timer ensures the timer starts with the new prescaler and ARR


	(*TIM4_CR1)|=(1<<0);          // enable counter
	
	// Led D8 On

	(*PD_ODR)|=(1<<4);                                        // initizing PD4 as high

	(*PD_DDR)|=(1<<4);                                        // Set PD4 as Output
	
	(*PD_CR1)|=(1<<4);                                        // Set PD4 as Push Pull

	(*PD_CR2)|=(1<<4);                                        // Set PD4 as Fast
	
	
	// enable interrupt
	
	_asm("rim");
	
	while(1){

	}
}

@far @interrupt
void TIM4_Update_ISR(void)
{
	// Clear interrupt flag
	(*TIM4_SR) &= ~(1<<0);
	
	// milli second
	milli_sec++;
	
  // Toggle LED PD4
	if(milli_sec>=1000){
		(*PD_ODR)=(*PD_ODR)^(1<<4);
		milli_sec=0;
	}
}
