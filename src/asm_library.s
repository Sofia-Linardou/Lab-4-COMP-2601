// For more information regarding assembler directives look here:
// https://sourceware.org/binutils/docs/as/ARM-Directives.html

    .text  // what follows goes in ROM
    .syntax unified // use the more modern form of ARM assembly language
    .cpu cortex-m0plus // which model CPU we have
    .thumb 
	// various constants for code that follows
  .equ ODR,0x14
	.equ IDR,0x10
	.equ GPIOB,0x50000400
	.equ RCC,0x40021000
  .equ IOPENR, 0x2C

	// mark symbols as being globally visible	
    .global asm_delay  // allow other project elements link to the symbol asm_delay
    .global asm_setPortBit  // allow other project elements link to the symbol asm_setPortBit

asm_delay:
	// delay routine in assembler
	// on entry R0 contains a number
	// this function counts down to zero from this number
	// and then returns
	subs R0,R0,#1
	bne	asm_delay
	bx LR

asm_setPortBit:
// On entry: 
// R0 points at the port (structure)
// R1 contains the bit number
	push {R0-R3,LR}
	movs R2, #1
	lsls R2,R2,R1
	ldr R3,[R0,#ODR]
	orrs R3,R2
	str R2,[R0,#ODR]
	pop {R0-R3,PC}

.end //end of file

