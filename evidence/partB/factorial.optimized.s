	.text
	.intel_syntax noprefix
	.file	"factorial.raw.ll"
	.globl	main                            # -- Begin function main
	.p2align	4, 0x90
	.type	main,@function
main:                                   # @main
# %bb.0:                                # %entry
	push	rax
	lea	rdi, [rip + .L.fmt.int]
	mov	esi, 720
	mov	al, 0
	call	printf@PLT
	xor	eax, eax
	pop	rcx
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.type	.L.fmt.int,@object              # @.fmt.int
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.fmt.int:
	.asciz	"%d\n"
	.size	.L.fmt.int, 4

	.section	".note.GNU-stack","",@progbits
