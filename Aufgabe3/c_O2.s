	.file	"main.c"
	.text
	.p2align 4
	.type	decode, @function
decode:
.LFB12:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	leaq	4080(%rdi), %r9
	xorl	%r15d, %r15d
	pxor	%xmm4, %xmm4
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movq	%rdi, %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	movl	$1, %r13d
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$8112, %rsp
	.cfi_def_cfa_offset 8168
	movsd	.LC1(%rip), %xmm5
	movq	%rsi, -112(%rsp)
	leaq	-88(%rsp), %rax
	leaq	4004(%rsp), %r12
	leaq	4008(%rsp), %r10
	leaq	8088(%rsp), %rbp
.L17:
	movq	%r13, -104(%rsp)
	movl	$1023, %edx
	movl	$1023, %esi
	movl	SAT_TAPS-4(,%r13,8), %edi
	movl	SAT_TAPS-8(,%r13,8), %ebx
	movq	%r9, -96(%rsp)
	leal	-1(%rdi), %r11d
	movq	%rax, %rdi
	subl	$1, %ebx
	.p2align 4
	.p2align 3
.L3:
	movl	%edx, %r8d
	movl	%r11d, %ecx
	movl	%edx, %r9d
	movl	%esi, %r13d
	shrl	%cl, %r8d
	movl	%ebx, %ecx
	shrl	$9, %r13d
	shrl	%cl, %r9d
	andl	$1, %r8d
	movl	%r9d, %ecx
	andl	$1, %ecx
	xorl	%r13d, %ecx
	cmpl	%ecx, %r8d
	movl	%edx, %r8d
	setne	%cl
	shrl	%r8d
	addq	$4, %rdi
	movzbl	%cl, %ecx
	leal	-1(%rcx,%rcx), %ecx
	movl	%ecx, -4(%rdi)
	movl	%esi, %ecx
	addl	%esi, %esi
	shrl	$2, %ecx
	andl	$1023, %esi
	andl	$1, %ecx
	xorl	%r13d, %ecx
	orl	%ecx, %esi
	movl	%edx, %ecx
	shrl	$2, %ecx
	xorl	%r8d, %ecx
	movl	%edx, %r8d
	shrl	$5, %r8d
	xorl	%r8d, %ecx
	movl	%edx, %r8d
	shrl	$7, %r8d
	xorl	%r8d, %ecx
	movl	%edx, %r8d
	shrl	$8, %r8d
	xorl	%r8d, %ecx
	movl	%edx, %r8d
	addl	%edx, %edx
	andl	$1, %ecx
	shrl	$9, %r8d
	andl	$1023, %edx
	xorl	%r8d, %ecx
	orl	%ecx, %edx
	cmpq	%rdi, %r12
	jne	.L3
	movq	-104(%rsp), %r13
	movq	-96(%rsp), %r9
	movq	%r10, %rsi
	movq	%r14, %rcx
.L5:
	xorl	%edx, %edx
	pxor	%xmm3, %xmm3
	.p2align 4
	.p2align 3
.L4:
	movdqu	(%rcx,%rdx), %xmm0
	movd	(%rax,%rdx), %xmm6
	addq	$4, %rdx
	movdqa	%xmm0, %xmm1
	pshufd	$0, %xmm6, %xmm2
	psrlq	$32, %xmm0
	pmuludq	%xmm2, %xmm1
	psrlq	$32, %xmm2
	pmuludq	%xmm2, %xmm0
	pshufd	$8, %xmm1, %xmm1
	pshufd	$8, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm1
	paddd	%xmm1, %xmm3
	cmpq	$4092, %rdx
	jne	.L4
	movaps	%xmm3, (%rsi)
	addq	$16, %rsi
	addq	$16, %rcx
	cmpq	%rsi, %rbp
	jne	.L5
	movq	%r9, %rdi
	movl	$1020, %r8d
.L7:
	xorl	%edx, %edx
	xorl	%esi, %esi
	.p2align 5
	.p2align 4
	.p2align 3
.L6:
	movl	(%rax,%rdx), %ecx
	imull	(%rdi,%rdx), %ecx
	addq	$4, %rdx
	addl	%ecx, %esi
	cmpq	$4092, %rdx
	jne	.L6
	movl	%esi, (%r10,%r8,4)
	addq	$1, %r8
	addq	$4, %rdi
	cmpq	$1023, %r8
	jne	.L7
	pxor	%xmm1, %xmm1
	xorl	%edx, %edx
	xorl	%edi, %edi
	xorl	%r8d, %r8d
	movapd	%xmm1, %xmm2
.L8:
	movl	(%r10,%rdx,4), %esi
	pxor	%xmm0, %xmm0
	movl	%esi, %ecx
	cvtsi2sdl	%esi, %xmm0
	addsd	%xmm0, %xmm2
	mulsd	%xmm0, %xmm0
	negl	%ecx
	cmovs	%esi, %ecx
	cmpl	%edi, %ecx
	cmovg	%edx, %r8d
	cmovg	%ecx, %edi
	addq	$1, %rdx
	addsd	%xmm0, %xmm1
	cmpq	$1023, %rdx
	jne	.L8
	divsd	%xmm5, %xmm2
	divsd	%xmm5, %xmm1
	movapd	%xmm2, %xmm0
	mulsd	%xmm2, %xmm0
	subsd	%xmm0, %xmm1
	movapd	%xmm1, %xmm0
	cmpnltsd	%xmm4, %xmm0
	andpd	%xmm1, %xmm0
	sqrtsd	%xmm0, %xmm0
	comisd	%xmm4, %xmm0
	jbe	.L14
	pxor	%xmm1, %xmm1
	cvtsi2sdl	%edi, %xmm1
	subsd	%xmm2, %xmm1
	divsd	%xmm0, %xmm1
	comisd	.LC2(%rip), %xmm1
	jb	.L14
	movl	%r8d, %ecx
	movq	-112(%rsp), %rbx
	movl	%r15d, %edx
	movl	4008(%rsp,%rcx,4), %ecx
	leaq	(%rdx,%rdx,2), %rdx
	movl	%r13d, (%rbx,%rdx,4)
	testl	%ecx, %ecx
	movl	%r8d, 8(%rbx,%rdx,4)
	setg	%cl
	addl	$1, %r15d
	movzbl	%cl, %ecx
	movl	%ecx, 4(%rbx,%rdx,4)
.L14:
	addq	$1, %r13
	cmpq	$25, %r13
	jne	.L17
	addq	$8112, %rsp
	.cfi_def_cfa_offset 56
	movl	%r15d, %eax
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE12:
	.size	decode, .-decode
	.p2align 4
	.type	now_ms, @function
now_ms:
.LFB13:
	.cfi_startproc
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movl	$1, %edi
	movq	%rsp, %rsi
	call	clock_gettime
	pxor	%xmm0, %xmm0
	cvtsi2sdq	(%rsp), %xmm0
	pxor	%xmm1, %xmm1
	mulsd	.LC3(%rip), %xmm0
	cvtsi2sdq	8(%rsp), %xmm1
	divsd	.LC4(%rip), %xmm1
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	addsd	%xmm1, %xmm0
	ret
	.cfi_endproc
.LFE13:
	.size	now_ms, .-now_ms
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC5:
	.string	"Aufruf: %s <summensignal.txt>\n"
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC6:
	.string	"r"
	.section	.rodata.str1.8
	.align 8
.LC7:
	.string	"Fehler: Datei kann nicht geoeffnet werden: %s\n"
	.align 8
.LC8:
	.string	"Fehler: Kein Speicher fuer das Summensignal.\n"
	.section	.rodata.str1.1
.LC9:
	.string	"%d"
	.section	.rodata.str1.8
	.align 8
.LC10:
	.string	"Fehler: Summensignal muss mindestens %d Chips enthalten (Datei hat %ld).\n"
	.align 8
.LC11:
	.string	"[Timing] load_signal: %.3f ms\n"
	.section	.rodata.str1.1
.LC12:
	.string	"[Timing] decode: %.3f ms\n"
	.section	.rodata.str1.8
	.align 8
.LC13:
	.string	"Satellite %d has sent bit %d (delta = %d)\n"
	.align 8
.LC14:
	.string	"Kein Satellitensignal erkannt.\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB14:
	.cfi_startproc
	subq	$344, %rsp
	.cfi_def_cfa_offset 352
	movq	%rbx, 312(%rsp)
	.cfi_offset 3, -40
	movq	%rsi, %rbx
	cmpl	$2, %edi
	je	.L34
	movq	(%rsi), %rdx
	movq	stderr(%rip), %rdi
	movl	$.LC5, %esi
	xorl	%eax, %eax
	call	fprintf
.L35:
	movl	$1, %eax
.L33:
	movq	312(%rsp), %rbx
	addq	$344, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L34:
	.cfi_restore_state
	movq	%r13, 336(%rsp)
	.cfi_offset 13, -16
	call	now_ms
	movq	8(%rbx), %rbx
	movl	$.LC6, %esi
	movsd	%xmm0, (%rsp)
	movq	%rbx, %rdi
	call	fopen
	movq	%rax, %r13
	testq	%rax, %rax
	je	.L54
	movl	$8184, %edi
	movq	%rbp, 320(%rsp)
	.cfi_offset 6, -32
	call	malloc
	movq	%rax, %rbp
	testq	%rax, %rax
	je	.L55
	movq	%r12, 328(%rsp)
	.cfi_offset 12, -24
	xorl	%ebx, %ebx
	movl	$2046, %r12d
	jmp	.L38
	.p2align 4,,10
	.p2align 3
.L39:
	movl	16(%rsp), %eax
	movl	%eax, 0(%rbp,%rbx,4)
	addq	$1, %rbx
.L38:
	xorl	%eax, %eax
	leaq	16(%rsp), %rdx
	movl	$.LC9, %esi
	movq	%r13, %rdi
	call	__isoc99_fscanf
	cmpl	$1, %eax
	jne	.L56
	cmpq	%r12, %rbx
	jne	.L39
	leaq	0(,%rbx,8), %rsi
	movq	%rbp, %rdi
	leaq	(%rbx,%rbx), %r12
	call	realloc
	testq	%rax, %rax
	je	.L57
	movq	%rax, %rbp
	jmp	.L39
.L56:
	movq	%r13, %rdi
	call	fclose
	cmpq	$1022, %rbx
	jle	.L58
	leaq	0(,%rbx,8), %rsi
	movq	%rbp, %rdi
	call	realloc
	movq	%rax, %r12
	testq	%rax, %rax
	je	.L59
	leaq	(%rax,%rbx,4), %rcx
	.p2align 4
	.p2align 4
	.p2align 3
.L43:
	movl	(%rax), %edx
	movl	%edx, (%rax,%rbx,4)
	addq	$4, %rax
	cmpq	%rcx, %rax
	jne	.L43
	call	now_ms
	movq	%xmm0, %r13
	call	now_ms
	leaq	16(%rsp), %rsi
	movq	%r12, %rdi
	movsd	%xmm0, 8(%rsp)
	call	decode
	movl	%eax, %ebp
	call	now_ms
	movq	%r13, %xmm1
	subsd	(%rsp), %xmm1
	movq	stderr(%rip), %rdi
	movq	%xmm0, %rbx
	movl	$.LC11, %esi
	movl	$1, %eax
	movapd	%xmm1, %xmm0
	call	fprintf
	movq	%rbx, %xmm2
	subsd	8(%rsp), %xmm2
	movq	stderr(%rip), %rdi
	movl	$.LC12, %esi
	movl	$1, %eax
	movapd	%xmm2, %xmm0
	call	fprintf
	testl	%ebp, %ebp
	je	.L44
	imulq	$12, %rbp, %rbp
	leaq	16(%rsp), %rbx
	addq	%rbx, %rbp
	.p2align 4
	.p2align 3
.L45:
	movl	8(%rbx), %ecx
	movl	4(%rbx), %edx
	movl	$.LC13, %edi
	xorl	%eax, %eax
	movl	(%rbx), %esi
	addq	$12, %rbx
	call	printf
	cmpq	%rbp, %rbx
	jne	.L45
.L46:
	movq	%r12, %rdi
	call	free
	movq	320(%rsp), %rbp
	.cfi_remember_state
	.cfi_restore 6
	movq	328(%rsp), %r12
	.cfi_restore 12
	xorl	%eax, %eax
	movq	336(%rsp), %r13
	.cfi_restore 13
	jmp	.L33
.L44:
	.cfi_restore_state
	movl	$31, %edx
	movl	$1, %esi
	movl	$.LC14, %edi
	movq	stderr(%rip), %rcx
	call	fwrite
	jmp	.L46
.L58:
	movq	%rbp, %rdi
	call	free
	movq	%rbx, %rcx
	movl	$1023, %edx
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
	movl	$.LC10, %esi
	call	fprintf
	movq	320(%rsp), %rbp
	.cfi_restore 6
	movq	328(%rsp), %r12
	.cfi_restore 12
.L37:
	call	now_ms
	movq	336(%rsp), %r13
	.cfi_restore 13
	jmp	.L35
.L57:
	.cfi_offset 6, -32
	.cfi_offset 12, -24
	.cfi_offset 13, -16
	movq	%rbp, %rdi
	call	free
	movq	%r13, %rdi
	call	fclose
.L53:
	movl	$45, %edx
	movl	$1, %esi
	movl	$.LC8, %edi
	movq	stderr(%rip), %rcx
	call	fwrite
	movq	320(%rsp), %rbp
	.cfi_remember_state
	.cfi_restore 6
	movq	328(%rsp), %r12
	.cfi_restore 12
	jmp	.L37
.L59:
	.cfi_restore_state
	movq	%rbp, %rdi
	call	free
	jmp	.L53
.L54:
	.cfi_restore 6
	.cfi_restore 12
	movq	stderr(%rip), %rdi
	movq	%rbx, %rdx
	movl	$.LC7, %esi
	xorl	%eax, %eax
	call	fprintf
	jmp	.L37
.L55:
	.cfi_offset 6, -32
	movq	%r13, %rdi
	call	fclose
	movl	$45, %edx
	movl	$1, %esi
	movq	stderr(%rip), %rcx
	movl	$.LC8, %edi
	call	fwrite
	movq	320(%rsp), %rbp
	.cfi_restore 6
	jmp	.L37
	.cfi_endproc
.LFE14:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	SAT_TAPS, @object
	.size	SAT_TAPS, 192
SAT_TAPS:
	.long	2
	.long	6
	.long	3
	.long	7
	.long	4
	.long	8
	.long	5
	.long	9
	.long	1
	.long	9
	.long	2
	.long	10
	.long	1
	.long	8
	.long	2
	.long	9
	.long	3
	.long	10
	.long	2
	.long	3
	.long	3
	.long	4
	.long	5
	.long	6
	.long	6
	.long	7
	.long	7
	.long	8
	.long	8
	.long	9
	.long	9
	.long	10
	.long	1
	.long	4
	.long	2
	.long	5
	.long	3
	.long	6
	.long	4
	.long	7
	.long	5
	.long	8
	.long	6
	.long	9
	.long	1
	.long	3
	.long	4
	.long	6
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC1:
	.long	0
	.long	1083176960
	.align 8
.LC2:
	.long	0
	.long	1075052544
	.align 8
.LC3:
	.long	0
	.long	1083129856
	.align 8
.LC4:
	.long	0
	.long	1093567616
	.ident	"GCC: (GNU) 16.2.1 20261029 (Red Hat 16.2.1-3)"
	.section	.note.GNU-stack,"",@progbits
