	.cpu cortex-m4
	.arch armv7e-m
	.fpu softvfp
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 1
	.eabi_attribute 30, 1
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"memory_demo.c"
	.text
	.align	1
	.global	simulate_hardware_poll
	.syntax unified
	.thumb
	.thumb_func
	.type	simulate_hardware_poll, %function
simulate_hardware_poll:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
.L2:
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L2
	bx	lr
	.size	simulate_hardware_poll, .-simulate_hardware_poll
	.align	1
	.global	calculate_sum
	.syntax unified
	.thumb
	.thumb_func
	.type	calculate_sum, %function
calculate_sum:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	add	r0, r0, r1
	bx	lr
	.size	calculate_sum, .-calculate_sum
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"=== MEMORY SECTIONS ===\000"
	.align	2
.LC1:
	.ascii	".data  (initialized global) : %p\012\000"
	.align	2
.LC2:
	.ascii	".bss   (uninitialized)     : %p\012\000"
	.align	2
.LC3:
	.ascii	".rodata (read-only)        : %p\012\000"
	.align	2
.LC4:
	.ascii	"Stack  (local main)        : %p\012\000"
	.align	2
.LC5:
	.ascii	"\012=== STRUCT PADDING & ALIGNMENT ===\000"
	.align	2
.LC6:
	.ascii	"Size of UnpaddedStruct     : %zu bytes (Padding add"
	.ascii	"ed)\012\000"
	.align	2
.LC7:
	.ascii	"Size of PackedStruct       : %zu bytes (__attribute"
	.ascii	"__((packed)))\012\000"
	.align	2
.LC8:
	.ascii	"\012Calculation Result: %d\012\000"
	.text
	.align	1
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	sp, sp, #8
	movs	r3, #10
	str	r3, [sp, #4]
	ldr	r0, .L6
	bl	puts
	ldr	r4, .L6+4
	mov	r1, r4
	ldr	r0, .L6+8
	bl	printf
	ldr	r1, .L6+12
	ldr	r0, .L6+16
	bl	printf
	ldr	r1, .L6+20
	ldr	r0, .L6+24
	bl	printf
	add	r1, sp, #4
	ldr	r0, .L6+28
	bl	printf
	ldr	r0, .L6+32
	bl	puts
	movs	r1, #12
	ldr	r0, .L6+36
	bl	printf
	movs	r1, #6
	ldr	r0, .L6+40
	bl	printf
	ldr	r1, [sp, #4]
	ldr	r0, [r4]
	bl	calculate_sum
	mov	r1, r0
	ldr	r0, .L6+44
	bl	printf
	movs	r0, #0
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L7:
	.align	2
.L6:
	.word	.LC0
	.word	.LANCHOR0
	.word	.LC1
	.word	.LANCHOR1
	.word	.LC2
	.word	.LANCHOR2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.size	main, .-main
	.global	global_rodata
	.global	global_uninitialized
	.global	global_initialized
	.section	.rodata
	.align	2
	.set	.LANCHOR2,. + 0
	.type	global_rodata, %object
	.size	global_rodata, 4
global_rodata:
	.word	100
	.data
	.align	2
	.set	.LANCHOR0,. + 0
	.type	global_initialized, %object
	.size	global_initialized, 4
global_initialized:
	.word	42
	.bss
	.align	2
	.set	.LANCHOR1,. + 0
	.type	global_uninitialized, %object
	.size	global_uninitialized, 4
global_uninitialized:
	.space	4
	.ident	"GCC: (15:14.2.rel1-1) 14.2.1 20241119"
