.syntax unified
.cpu cortex-m4
.thumb

.section .isr_vector, "a"
    .word _estack              @ word 0: initial stack pointer
    .word Reset_Handler        @ word 1: where code starts
    .word NMI_Handler
    .word HardFault_Handler
.section .text
.global Reset_Handler
.type Reset_Handler, %function
Reset_Handler:
    ldr  r0, =_sidata          @ r0 = where .data values sit in Flash
    ldr  r1, =_sdata           @ r1 = start of .data in RAM
    ldr  r2, =_edata           @ r2 = end of .data in RAM
copy:
    cmp  r1, r2
    bcs  zero_init             @ r1 >= r2: finished copying
    ldr  r3, [r0], #4          @ read a word from Flash, advance r0
    str  r3, [r1], #4          @ write it to RAM, advance r1
    b    copy

zero_init:
    ldr  r1, =_sbss
    ldr  r2, =_ebss
    movs r3, #0
zero:
    cmp  r1, r2
    bcs  done
    str  r3, [r1], #4          @ write 0, advance
    b    zero

done:
    bl   main
hang:
    b    hang                  @ if main returns, stay here
