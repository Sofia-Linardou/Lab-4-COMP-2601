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
	.global asm_clearPortBit
	.global asm_setup

asm_setup:
	push {R0-R3,LR} // saves the registers R0 to R3 and saves their address in the LR
	movs R0,[RCC]
	movs R1, [IOPENR]

	
	movs R2, #3
	lsls GPIOB, GPIOB, R2
	str GPIOB, [R0, #1]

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
	push {R0-R3,LR} // saves the registers R0 to R3 and saves their address in the LR
	movs R2, #1 // copies the value of 1 in hexadecimal to the R2 register
	lsls R2,R2,R1 // shifts the bits in R2 by the count of R1 to the left and stores the result R2.
	ldr R3,[R0,#ODR] // adds an offset of the ODR value in hexadecimal to R0 and saves that memory address in R3
	orrs R3,R2 // does an OR operation between R3 and R2 and saves the result in R3
	str R2,[R0,#ODR] // adds an offset based on the ODR value in hexadecimal, saves it in R0 and saves that address in R2. 
	pop {R0-R3,PC} // restores the values of registers R0-R3 (resetting the count)

asm_clearPortBit:
// on entry:
// R0 points at the port (structure)
// R1 contains the bit number
	push {R0-R3,LR} // saves the registers R0 to R3 and saves their address in the LR
	movs R2, #1 // copies the value of 1 in hexadecimal to the R2 register
	lsls R2,R2,R1 // shifts the bits in R2 by the count of R1 to the left and stores the result R2.
	ldr R3,[R0,#ODR] // adds an offset of the ODR value in hexadecimal to R0 and saves that memory address in R3
	bics R2, R3

	str R2,[R0,#ODR] // adds an offset based on the ODR value in hexadecimal, saves it in R0 and saves that address in R2. 
	pop {R0-R3,PC} // restores the values of registers R0-R3 (resetting the count)


.end //end of file

