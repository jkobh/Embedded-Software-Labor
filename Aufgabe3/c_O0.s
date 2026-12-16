	.file	"main.c"
	.text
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
	.text
	.type	lfsr_bit, @function
lfsr_bit:
.LFB0:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	%edi, -4(%rbp)
	movl	%esi, -8(%rbp)
	movl	-8(%rbp), %eax
	subl	$1, %eax
	movl	-4(%rbp), %edx
	movl	%eax, %ecx
	shrl	%cl, %edx
	movl	%edx, %eax
	andl	$1, %eax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	lfsr_bit, .-lfsr_bit
	.type	lfsr_advance, @function
lfsr_advance:
.LFB1:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	%edi, -4(%rbp)
	movl	%esi, -8(%rbp)
	movl	-4(%rbp), %eax
	addl	%eax, %eax
	andl	$1023, %eax
	movl	%eax, %edx
	movl	-8(%rbp), %eax
	andl	$1, %eax
	orl	%edx, %eax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.size	lfsr_advance, .-lfsr_advance
	.type	generate_gold_code, @function
generate_gold_code:
.LFB2:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%rbx
	subq	$48, %rsp
	.cfi_offset 3, -24
	movl	%edi, -44(%rbp)
	movq	%rsi, -56(%rbp)
	movl	-44(%rbp), %eax
	subl	$1, %eax
	cltq
	movl	SAT_TAPS(,%rax,8), %eax
	movl	%eax, -24(%rbp)
	movl	-44(%rbp), %eax
	subl	$1, %eax
	cltq
	movl	SAT_TAPS+4(,%rax,8), %eax
	movl	%eax, -28(%rbp)
	movl	$1023, -12(%rbp)
	movl	$1023, -16(%rbp)
	movl	$0, -20(%rbp)
	jmp	.L6
.L9:
	movl	-12(%rbp), %eax
	movl	$10, %esi
	movl	%eax, %edi
	call	lfsr_bit
	movl	%eax, %ebx
	movl	-24(%rbp), %edx
	movl	-16(%rbp), %eax
	movl	%edx, %esi
	movl	%eax, %edi
	call	lfsr_bit
	xorl	%eax, %ebx
	movl	-28(%rbp), %edx
	movl	-16(%rbp), %eax
	movl	%edx, %esi
	movl	%eax, %edi
	call	lfsr_bit
	xorl	%ebx, %eax
	movl	%eax, -32(%rbp)
	cmpl	$0, -32(%rbp)
	je	.L7
	movl	$1, %ecx
	jmp	.L8
.L7:
	movl	$-1, %ecx
.L8:
	movl	-20(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	movq	-56(%rbp), %rax
	addq	%rdx, %rax
	movl	%ecx, (%rax)
	movl	-12(%rbp), %eax
	movl	$3, %esi
	movl	%eax, %edi
	call	lfsr_bit
	movl	%eax, %ebx
	movl	-12(%rbp), %eax
	movl	$10, %esi
	movl	%eax, %edi
	call	lfsr_bit
	movl	%ebx, %edx
	xorl	%eax, %edx
	movl	-12(%rbp), %eax
	movl	%edx, %esi
	movl	%eax, %edi
	call	lfsr_advance
	movl	%eax, -12(%rbp)
	movl	-16(%rbp), %eax
	movl	$2, %esi
	movl	%eax, %edi
	call	lfsr_bit
	movl	%eax, %ebx
	movl	-16(%rbp), %eax
	movl	$3, %esi
	movl	%eax, %edi
	call	lfsr_bit
	xorl	%eax, %ebx
	movl	-16(%rbp), %eax
	movl	$6, %esi
	movl	%eax, %edi
	call	lfsr_bit
	xorl	%eax, %ebx
	movl	-16(%rbp), %eax
	movl	$8, %esi
	movl	%eax, %edi
	call	lfsr_bit
	xorl	%eax, %ebx
	movl	-16(%rbp), %eax
	movl	$9, %esi
	movl	%eax, %edi
	call	lfsr_bit
	xorl	%eax, %ebx
	movl	-16(%rbp), %eax
	movl	$10, %esi
	movl	%eax, %edi
	call	lfsr_bit
	movl	%ebx, %edx
	xorl	%eax, %edx
	movl	-16(%rbp), %eax
	movl	%edx, %esi
	movl	%eax, %edi
	call	lfsr_advance
	movl	%eax, -16(%rbp)
	addl	$1, -20(%rbp)
.L6:
	cmpl	$1022, -20(%rbp)
	jle	.L9
	nop
	nop
	movq	-8(%rbp), %rbx
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE2:
	.size	generate_gold_code, .-generate_gold_code
	.section	.rodata
.LC0:
	.string	"r"
	.align 8
.LC1:
	.string	"Fehler: Datei kann nicht geoeffnet werden: %s\n"
	.align 8
.LC2:
	.string	"Fehler: Kein Speicher fuer das Summensignal.\n"
.LC3:
	.string	"%d"
	.align 8
.LC4:
	.string	"Fehler: Summensignal muss mindestens %d Chips enthalten (Datei hat %ld).\n"
	.text
	.type	load_signal, @function
load_signal:
.LFB3:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$80, %rsp
	movq	%rdi, -72(%rbp)
	movq	%rsi, -80(%rbp)
	movq	-72(%rbp), %rax
	movl	$.LC0, %esi
	movq	%rax, %rdi
	call	fopen
	movq	%rax, -40(%rbp)
	cmpq	$0, -40(%rbp)
	jne	.L11
	movq	stderr(%rip), %rax
	movq	-72(%rbp), %rdx
	movl	$.LC1, %esi
	movq	%rax, %rdi
	movl	$0, %eax
	call	fprintf
	movq	$-1, %rax
	jmp	.L22
.L11:
	movq	$0, -8(%rbp)
	movq	$2046, -16(%rbp)
	movq	-16(%rbp), %rax
	salq	$2, %rax
	movq	%rax, %rdi
	call	malloc
	movq	%rax, -24(%rbp)
	cmpq	$0, -24(%rbp)
	jne	.L14
	movq	-40(%rbp), %rax
	movq	%rax, %rdi
	call	fclose
	movq	stderr(%rip), %rax
	movq	%rax, %rcx
	movl	$45, %edx
	movl	$1, %esi
	movl	$.LC2, %edi
	call	fwrite
	movq	$-1, %rax
	jmp	.L22
.L17:
	movq	-8(%rbp), %rax
	cmpq	-16(%rbp), %rax
	jne	.L15
	salq	-16(%rbp)
	movq	-16(%rbp), %rax
	leaq	0(,%rax,4), %rdx
	movq	-24(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	realloc
	movq	%rax, -56(%rbp)
	cmpq	$0, -56(%rbp)
	jne	.L16
	movq	-24(%rbp), %rax
	movq	%rax, %rdi
	call	free
	movq	-40(%rbp), %rax
	movq	%rax, %rdi
	call	fclose
	movq	stderr(%rip), %rax
	movq	%rax, %rcx
	movl	$45, %edx
	movl	$1, %esi
	movl	$.LC2, %edi
	call	fwrite
	movq	$-1, %rax
	jmp	.L22
.L16:
	movq	-56(%rbp), %rax
	movq	%rax, -24(%rbp)
.L15:
	movq	-8(%rbp), %rax
	leaq	1(%rax), %rdx
	movq	%rdx, -8(%rbp)
	leaq	0(,%rax,4), %rdx
	movq	-24(%rbp), %rax
	addq	%rax, %rdx
	movl	-60(%rbp), %eax
	movl	%eax, (%rdx)
.L14:
	leaq	-60(%rbp), %rdx
	movq	-40(%rbp), %rax
	movl	$.LC3, %esi
	movq	%rax, %rdi
	movl	$0, %eax
	call	__isoc99_fscanf
	cmpl	$1, %eax
	je	.L17
	movq	-40(%rbp), %rax
	movq	%rax, %rdi
	call	fclose
	cmpq	$1022, -8(%rbp)
	jg	.L18
	movq	-24(%rbp), %rax
	movq	%rax, %rdi
	call	free
	movq	stderr(%rip), %rax
	movq	-8(%rbp), %rdx
	movq	%rdx, %rcx
	movl	$1023, %edx
	movl	$.LC4, %esi
	movq	%rax, %rdi
	movl	$0, %eax
	call	fprintf
	movq	$-1, %rax
	jmp	.L22
.L18:
	movq	-8(%rbp), %rax
	leaq	0(,%rax,8), %rdx
	movq	-24(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	realloc
	movq	%rax, -48(%rbp)
	cmpq	$0, -48(%rbp)
	jne	.L19
	movq	-24(%rbp), %rax
	movq	%rax, %rdi
	call	free
	movq	stderr(%rip), %rax
	movq	%rax, %rcx
	movl	$45, %edx
	movl	$1, %esi
	movl	$.LC2, %edi
	call	fwrite
	movq	$-1, %rax
	jmp	.L22
.L19:
	movq	$0, -32(%rbp)
	jmp	.L20
.L21:
	movq	-32(%rbp), %rax
	leaq	0(,%rax,4), %rdx
	movq	-48(%rbp), %rax
	addq	%rdx, %rax
	movq	-8(%rbp), %rcx
	movq	-32(%rbp), %rdx
	addq	%rcx, %rdx
	leaq	0(,%rdx,4), %rcx
	movq	-48(%rbp), %rdx
	addq	%rcx, %rdx
	movl	(%rax), %eax
	movl	%eax, (%rdx)
	addq	$1, -32(%rbp)
.L20:
	movq	-32(%rbp), %rax
	cmpq	-8(%rbp), %rax
	jl	.L21
	movq	-80(%rbp), %rax
	movq	-48(%rbp), %rdx
	movq	%rdx, (%rax)
	movq	-8(%rbp), %rax
.L22:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	load_signal, .-load_signal
	.type	decode, @function
decode:
.LFB4:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$8320, %rsp
	movq	%rdi, -8312(%rbp)
	movq	%rsi, -8320(%rbp)
	movl	$0, -4(%rbp)
	movl	$1, -8(%rbp)
	jmp	.L24
.L39:
	leaq	-4208(%rbp), %rdx
	movl	-8(%rbp), %eax
	movq	%rdx, %rsi
	movl	%eax, %edi
	call	generate_gold_code
	movl	$0, -12(%rbp)
	jmp	.L25
.L28:
	movl	-12(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	movq	-8312(%rbp), %rax
	addq	%rdx, %rax
	movq	%rax, -104(%rbp)
	movl	$0, -16(%rbp)
	movl	$0, -20(%rbp)
	jmp	.L26
.L27:
	movl	-20(%rbp), %eax
	cltq
	movl	-4208(%rbp,%rax,4), %edx
	movl	-20(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rcx
	movq	-104(%rbp), %rax
	addq	%rcx, %rax
	movl	(%rax), %eax
	imull	%edx, %eax
	addl	%eax, -16(%rbp)
	addl	$1, -20(%rbp)
.L26:
	cmpl	$1022, -20(%rbp)
	jle	.L27
	movl	-12(%rbp), %eax
	cltq
	movl	-16(%rbp), %edx
	movl	%edx, -8304(%rbp,%rax,4)
	addl	$1, -12(%rbp)
.L25:
	cmpl	$1022, -12(%rbp)
	jle	.L28
	pxor	%xmm0, %xmm0
	movsd	%xmm0, -32(%rbp)
	pxor	%xmm0, %xmm0
	movsd	%xmm0, -40(%rbp)
	movl	$0, -44(%rbp)
	movl	$0, -48(%rbp)
	movl	$0, -52(%rbp)
	jmp	.L29
.L31:
	movl	-52(%rbp), %eax
	cltq
	movl	-8304(%rbp,%rax,4), %eax
	movl	%eax, -92(%rbp)
	pxor	%xmm0, %xmm0
	cvtsi2sdl	-92(%rbp), %xmm0
	movsd	-32(%rbp), %xmm1
	addsd	%xmm1, %xmm0
	movsd	%xmm0, -32(%rbp)
	pxor	%xmm1, %xmm1
	cvtsi2sdl	-92(%rbp), %xmm1
	pxor	%xmm0, %xmm0
	cvtsi2sdl	-92(%rbp), %xmm0
	mulsd	%xmm1, %xmm0
	movsd	-40(%rbp), %xmm1
	addsd	%xmm1, %xmm0
	movsd	%xmm0, -40(%rbp)
	movl	-92(%rbp), %eax
	movl	%eax, %edx
	negl	%edx
	cmovns	%edx, %eax
	movl	%eax, -96(%rbp)
	movl	-96(%rbp), %eax
	cmpl	-48(%rbp), %eax
	jle	.L30
	movl	-96(%rbp), %eax
	movl	%eax, -48(%rbp)
	movl	-52(%rbp), %eax
	movl	%eax, -44(%rbp)
.L30:
	addl	$1, -52(%rbp)
.L29:
	cmpl	$1022, -52(%rbp)
	jle	.L31
	movsd	-32(%rbp), %xmm0
	movsd	.LC6(%rip), %xmm1
	divsd	%xmm1, %xmm0
	movsd	%xmm0, -80(%rbp)
	movsd	-40(%rbp), %xmm0
	movsd	.LC6(%rip), %xmm2
	movapd	%xmm0, %xmm1
	divsd	%xmm2, %xmm1
	movsd	-80(%rbp), %xmm0
	movapd	%xmm0, %xmm2
	mulsd	%xmm0, %xmm2
	subsd	%xmm2, %xmm1
	movapd	%xmm1, %xmm0
	movsd	%xmm0, -64(%rbp)
	pxor	%xmm0, %xmm0
	comisd	-64(%rbp), %xmm0
	jbe	.L32
	pxor	%xmm0, %xmm0
	movsd	%xmm0, -64(%rbp)
.L32:
	movq	-64(%rbp), %rax
	movq	%rax, %xmm0
	call	sqrt
	movq	%xmm0, %rax
	movq	%rax, -88(%rbp)
	movsd	-88(%rbp), %xmm0
	pxor	%xmm1, %xmm1
	comisd	%xmm1, %xmm0
	jbe	.L44
	pxor	%xmm0, %xmm0
	cvtsi2sdl	-48(%rbp), %xmm0
	subsd	-80(%rbp), %xmm0
	divsd	-88(%rbp), %xmm0
	movsd	%xmm0, -72(%rbp)
	jmp	.L36
.L44:
	pxor	%xmm0, %xmm0
	movsd	%xmm0, -72(%rbp)
.L36:
	movsd	-72(%rbp), %xmm0
	comisd	.LC7(%rip), %xmm0
	jb	.L37
	movl	-4(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	salq	$2, %rax
	movq	%rax, %rdx
	movq	-8320(%rbp), %rax
	addq	%rax, %rdx
	movl	-8(%rbp), %eax
	movl	%eax, (%rdx)
	movl	-44(%rbp), %eax
	cltq
	movl	-8304(%rbp,%rax,4), %eax
	testl	%eax, %eax
	setg	%cl
	movl	-4(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	salq	$2, %rax
	movq	%rax, %rdx
	movq	-8320(%rbp), %rax
	addq	%rax, %rdx
	movzbl	%cl, %eax
	movl	%eax, 4(%rdx)
	movl	-4(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	salq	$2, %rax
	movq	%rax, %rdx
	movq	-8320(%rbp), %rax
	addq	%rax, %rdx
	movl	-44(%rbp), %eax
	movl	%eax, 8(%rdx)
	addl	$1, -4(%rbp)
.L37:
	addl	$1, -8(%rbp)
.L24:
	cmpl	$24, -8(%rbp)
	jle	.L39
	movl	-4(%rbp), %eax
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4:
	.size	decode, .-decode
	.type	now_ms, @function
now_ms:
.LFB5:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	leaq	-16(%rbp), %rax
	movq	%rax, %rsi
	movl	$1, %edi
	call	clock_gettime
	movq	-16(%rbp), %rax
	pxor	%xmm1, %xmm1
	cvtsi2sdq	%rax, %xmm1
	movsd	.LC8(%rip), %xmm0
	mulsd	%xmm0, %xmm1
	movq	-8(%rbp), %rax
	pxor	%xmm0, %xmm0
	cvtsi2sdq	%rax, %xmm0
	movsd	.LC9(%rip), %xmm2
	divsd	%xmm2, %xmm0
	addsd	%xmm1, %xmm0
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE5:
	.size	now_ms, .-now_ms
	.section	.rodata
	.align 8
.LC10:
	.string	"Aufruf: %s <summensignal.txt>\n"
	.align 8
.LC11:
	.string	"[Timing] load_signal: %.3f ms\n"
.LC12:
	.string	"[Timing] decode: %.3f ms\n"
	.align 8
.LC13:
	.string	"Satellite %d has sent bit %d (delta = %d)\n"
	.align 8
.LC14:
	.string	"Kein Satellitensignal erkannt.\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB6:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$368, %rsp
	movl	%edi, -356(%rbp)
	movq	%rsi, -368(%rbp)
	cmpl	$2, -356(%rbp)
	je	.L48
	movq	-368(%rbp), %rax
	movq	(%rax), %rdx
	movq	stderr(%rip), %rax
	movl	$.LC10, %esi
	movq	%rax, %rdi
	movl	$0, %eax
	call	fprintf
	movl	$1, %eax
	jmp	.L54
.L48:
	movq	$0, -64(%rbp)
	call	now_ms
	movq	%xmm0, %rax
	movq	%rax, -16(%rbp)
	movq	-368(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rax
	leaq	-64(%rbp), %rdx
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	load_signal
	movq	%rax, -24(%rbp)
	call	now_ms
	movq	%xmm0, %rax
	movq	%rax, -32(%rbp)
	cmpq	$0, -24(%rbp)
	jns	.L50
	movl	$1, %eax
	jmp	.L54
.L50:
	call	now_ms
	movq	%xmm0, %rax
	movq	%rax, -40(%rbp)
	movq	-64(%rbp), %rax
	leaq	-352(%rbp), %rdx
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	decode
	movl	%eax, -44(%rbp)
	call	now_ms
	movq	%xmm0, %rax
	movq	%rax, -56(%rbp)
	movsd	-32(%rbp), %xmm0
	subsd	-16(%rbp), %xmm0
	movq	%xmm0, %rdx
	movq	stderr(%rip), %rax
	movq	%rdx, %xmm0
	movl	$.LC11, %esi
	movq	%rax, %rdi
	movl	$1, %eax
	call	fprintf
	movsd	-56(%rbp), %xmm0
	subsd	-40(%rbp), %xmm0
	movq	%xmm0, %rdx
	movq	stderr(%rip), %rax
	movq	%rdx, %xmm0
	movl	$.LC12, %esi
	movq	%rax, %rdi
	movl	$1, %eax
	call	fprintf
	movl	$0, -4(%rbp)
	jmp	.L51
.L52:
	movl	-4(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	salq	$2, %rax
	addq	%rbp, %rax
	subq	$344, %rax
	movl	(%rax), %ecx
	movl	-4(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	salq	$2, %rax
	addq	%rbp, %rax
	subq	$348, %rax
	movl	(%rax), %esi
	movl	-4(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	salq	$2, %rax
	addq	%rbp, %rax
	subq	$352, %rax
	movl	(%rax), %eax
	movl	%esi, %edx
	movl	%eax, %esi
	movl	$.LC13, %edi
	movl	$0, %eax
	call	printf
	addl	$1, -4(%rbp)
.L51:
	movl	-4(%rbp), %eax
	cmpl	-44(%rbp), %eax
	jl	.L52
	cmpl	$0, -44(%rbp)
	jne	.L53
	movq	stderr(%rip), %rax
	movq	%rax, %rcx
	movl	$31, %edx
	movl	$1, %esi
	movl	$.LC14, %edi
	call	fwrite
.L53:
	movq	-64(%rbp), %rax
	movq	%rax, %rdi
	call	free
	movl	$0, %eax
.L54:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6:
	.size	main, .-main
	.section	.rodata
	.align 8
.LC6:
	.long	0
	.long	1083176960
	.align 8
.LC7:
	.long	0
	.long	1075052544
	.align 8
.LC8:
	.long	0
	.long	1083129856
	.align 8
.LC9:
	.long	0
	.long	1093567616
	.ident	"GCC: (GNU) 16.2.1 20261029 (Red Hat 16.2.1-3)"
	.section	.note.GNU-stack,"",@progbits
