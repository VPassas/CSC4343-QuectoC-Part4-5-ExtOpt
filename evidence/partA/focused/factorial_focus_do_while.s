	.text
	.intel_syntax noprefix
	.file	"factorial_focus_do_while.ll"
	.globl	main                            # -- Begin function main
	.p2align	4, 0x90
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:                                # %entry
	sub	rsp, 24
	.cfi_def_cfa_offset 32
	mov	dword ptr [rsp + 20], 6
	mov	dword ptr [rsp + 16], 1
	mov	dword ptr [rsp + 12], 2
	cmp	dword ptr [rsp + 20], 2
	jl	.LBB0_5
# %bb.1:                                # %if.then.1
	jmp	.LBB0_2
.LBB0_2:                                # %do.body.2
                                        # =>This Inner Loop Header: Depth=1
	mov	eax, dword ptr [rsp + 16]
	imul	eax, dword ptr [rsp + 12]
	mov	dword ptr [rsp + 16], eax
	mov	eax, dword ptr [rsp + 12]
	add	eax, 1
	mov	dword ptr [rsp + 12], eax
# %bb.3:                                # %do.cond.2
                                        #   in Loop: Header=BB0_2 Depth=1
	mov	eax, dword ptr [rsp + 12]
	cmp	eax, dword ptr [rsp + 20]
	jle	.LBB0_2
# %bb.4:                                # %do.end.2
	jmp	.LBB0_6
.LBB0_5:                                # %if.else.1
	jmp	.LBB0_6
.LBB0_6:                                # %if.end.1
	mov	esi, dword ptr [rsp + 16]
	lea	rdi, [rip + .L.fmt.int]
	mov	al, 0
	call	printf@PLT
	xor	eax, eax
	add	rsp, 24
	.cfi_def_cfa_offset 8
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        # -- End function
	.type	.L.fmt.int,@object              # @.fmt.int
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.fmt.int:
	.asciz	"%d\n"
	.size	.L.fmt.int, 4

	.type	.L.fmt.str,@object              # @.fmt.str
.L.fmt.str:
	.asciz	"%s\n"
	.size	.L.fmt.str, 4

	.section	".note.GNU-stack","",@progbits
