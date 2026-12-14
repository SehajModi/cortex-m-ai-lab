	.file	"memory_demo.c"
	.text
	.globl	simulate_hardware_poll
	.type	simulate_hardware_poll, @function
simulate_hardware_poll:
.LFB23:
	.cfi_startproc
	endbr64
	.p2align 3
.L2:
	movl	(%rdi), %eax
	testl	%eax, %eax
	je	.L2
	ret
	.cfi_endproc
.LFE23:
	.size	simulate_hardware_poll, .-simulate_hardware_poll
	.globl	calculate_sum
	.type	calculate_sum, @function
calculate_sum:
.LFB24:
	.cfi_startproc
	endbr64
	leal	(%rdi,%rsi), %eax
	ret
	.cfi_endproc
.LFE24:
	.size	calculate_sum, .-calculate_sum
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"=== MEMORY SECTIONS ==="
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC1:
	.string	".data  (initialized global) : %p\n"
	.align 8
.LC2:
	.string	".bss   (uninitialized)     : %p\n"
	.align 8
.LC3:
	.string	".rodata (read-only)        : %p\n"
	.align 8
.LC4:
	.string	"Stack  (local main)        : %p\n"
	.align 8
.LC5:
	.string	"\n=== STRUCT PADDING & ALIGNMENT ==="
	.align 8
.LC6:
	.string	"Size of UnpaddedStruct     : %zu bytes (Padding added)\n"
	.align 8
.LC7:
	.string	"Size of PackedStruct       : %zu bytes (__attribute__((packed)))\n"
	.section	.rodata.str1.1
.LC8:
	.string	"\nCalculation Result: %d\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB25:
	.cfi_startproc
	endbr64
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movq	%fs:40, %rax
	movq	%rax, 8(%rsp)
	xorl	%eax, %eax
	movl	$10, 4(%rsp)
	leaq	.LC0(%rip), %rdi
	call	puts@PLT
	leaq	global_initialized(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	leaq	global_uninitialized(%rip), %rdx
	leaq	.LC2(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	leaq	global_rodata(%rip), %rdx
	leaq	.LC3(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	leaq	4(%rsp), %rdx
	leaq	.LC4(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	leaq	.LC5(%rip), %rdi
	call	puts@PLT
	movl	$12, %edx
	leaq	.LC6(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$6, %edx
	leaq	.LC7(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	4(%rsp), %esi
	movl	global_initialized(%rip), %edi
	call	calculate_sum
	movl	%eax, %edx
	leaq	.LC8(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movq	8(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L7
	movl	$0, %eax
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L7:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE25:
	.size	main, .-main
	.globl	global_rodata
	.section	.rodata
	.align 4
	.type	global_rodata, @object
	.size	global_rodata, 4
global_rodata:
	.long	100
	.globl	global_uninitialized
	.bss
	.align 4
	.type	global_uninitialized, @object
	.size	global_uninitialized, 4
global_uninitialized:
	.zero	4
	.globl	global_initialized
	.data
	.align 4
	.type	global_initialized, @object
	.size	global_initialized, 4
global_initialized:
	.long	42
	.ident	"GCC: (Ubuntu 15.2.0-16ubuntu1) 15.2.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
