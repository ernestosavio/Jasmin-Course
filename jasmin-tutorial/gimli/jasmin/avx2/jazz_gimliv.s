	.att_syntax
	.text
	.p2align	5
	.globl	_jazz_gimliv
	.globl	jazz_gimliv
	.globl	_jazz_big_swapv
	.globl	jazz_big_swapv
	.globl	_jazz_small_swapv
	.globl	jazz_small_swapv
	.globl	_jazz_sboxv
	.globl	jazz_sboxv
_jazz_gimliv:
jazz_gimliv:
	ret
_jazz_big_swapv:
jazz_big_swapv:
	ret
_jazz_small_swapv:
jazz_small_swapv:
	ret
_jazz_sboxv:
jazz_sboxv:
	vmovdqu	(%rdi), %xmm0
	vmovdqu	16(%rdi), %xmm1
	vmovdqu	32(%rdi), %xmm2
	vmovdqu	%xmm0, (%rdi)
	vmovdqu	%xmm1, 16(%rdi)
	vmovdqu	%xmm2, 32(%rdi)
	ret
	.data
	.p2align	5
_glob_data:
glob_data:
G$rotate24pattern:
	.byte	1
	.byte	2
	.byte	3
	.byte	0
	.byte	5
	.byte	6
	.byte	7
	.byte	4
	.byte	9
	.byte	10
	.byte	11
	.byte	8
	.byte	13
	.byte	14
	.byte	15
	.byte	12
