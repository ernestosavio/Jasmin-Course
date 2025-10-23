	.att_syntax
	.text
	.p2align	5
	.globl	_jazz_gimli
	.globl	jazz_gimli
	.globl	_jazz_big_swap
	.globl	jazz_big_swap
	.globl	_jazz_small_swap
	.globl	jazz_small_swap
	.globl	_jazz_sbox
	.globl	jazz_sbox
	.globl	_jazz_sbox3
	.globl	jazz_sbox3
	.globl	_jazz_sbox2
	.globl	jazz_sbox2
	.globl	_jazz_sbox1
	.globl	jazz_sbox1
_jazz_gimli:
jazz_gimli:
	ret
_jazz_big_swap:
jazz_big_swap:
	ret
_jazz_small_swap:
jazz_small_swap:
	ret
_jazz_sbox:
jazz_sbox:
	ret
_jazz_sbox3:
jazz_sbox3:
	movl	$0, %eax
	ret
_jazz_sbox2:
jazz_sbox2:
	movl	$0, %eax
	ret
_jazz_sbox1:
jazz_sbox1:
	movl	$0, %eax
	ret
