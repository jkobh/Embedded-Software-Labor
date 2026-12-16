	.file	"main.cpp"
	.text
#APP
	.globl _ZSt21ios_base_library_initv
#NO_APP
	.align 2
	.p2align 4
	.type	_ZNSt12_Vector_baseIN12_GLOBAL__N_19DetectionESaIS1_EED2Ev.isra.0, @function
_ZNSt12_Vector_baseIN12_GLOBAL__N_19DetectionESaIS1_EED2Ev.isra.0:
.LFB4248:
	.cfi_startproc
	testq	%rdi, %rdi
	je	.L1
	subq	%rdi, %rsi
	jmp	_ZdlPvm
.L1:
	ret
	.cfi_endproc
.LFE4248:
	.size	_ZNSt12_Vector_baseIN12_GLOBAL__N_19DetectionESaIS1_EED2Ev.isra.0, .-_ZNSt12_Vector_baseIN12_GLOBAL__N_19DetectionESaIS1_EED2Ev.isra.0
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC3:
	.string	"vector::_M_realloc_append"
	.section	.text.unlikely,"ax",@progbits
.LCOLDB5:
	.text
.LHOTB5:
	.p2align 4
	.type	_ZN12_GLOBAL__N_1L6decodeERKSt6vectorIiSaIiEE, @function
_ZN12_GLOBAL__N_1L6decodeERKSt6vectorIiSaIiEE:
.LFB3284:
	.cfi_startproc
	.cfi_personality 0x3,__gxx_personality_v0
	.cfi_lsda 0x3,.LLSDA3284
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pxor	%xmm0, %xmm0
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rsi, %rbx
	subq	$8248, %rsp
	.cfi_def_cfa_offset 8304
	movq	$0, 16(%rdi)
	movups	%xmm0, (%rdi)
	movl	$288, %edi
	movq	%rsi, 16(%rsp)
.LEHB0:
	call	_Znwm
	movq	%rax, 0(%rbp)
	movl	$1, %r12d
	leaq	4140(%rsp), %r15
	leaq	4144(%rsp), %r14
	movq	%rax, 8(%rbp)
	addq	$288, %rax
	movq	%rax, 16(%rbp)
	movq	%rbx, %rax
	movq	8(%rbx), %rbx
	subq	(%rax), %rbx
	sarq	$2, %rbx
.L20:
	movq	_ZN12_GLOBAL__N_1L8SAT_TAPSE-8(,%r12,8), %rcx
	movl	$4092, %edx
	leaq	48(%rsp), %rdi
	xorl	%esi, %esi
	movq	%rcx, (%rsp)
	call	memset
	movq	(%rsp), %rcx
	leaq	48(%rsp), %rdi
	movl	$1023, %eax
	movl	$1023, %edx
	leal	-1(%rcx), %r13d
	sarq	$32, %rcx
	leal	-1(%rcx), %r11d
.L6:
	movl	%edx, %r8d
	movl	%eax, %esi
	movl	%r13d, %ecx
	movl	%eax, %r9d
	shrl	$9, %r8d
	shrl	%cl, %esi
	movl	%r11d, %ecx
	shrl	%cl, %r9d
	xorl	%r8d, %esi
	xorl	%r9d, %esi
	andl	$1, %esi
	cmpl	$1, %esi
	movl	%eax, %esi
	sbbl	%ecx, %ecx
	shrl	%esi
	addq	$4, %rdi
	orl	$1, %ecx
	movl	%ecx, -4(%rdi)
	movl	%edx, %ecx
	addl	%edx, %edx
	shrl	$2, %ecx
	andl	$1023, %edx
	xorl	%r8d, %ecx
	andl	$1, %ecx
	orl	%ecx, %edx
	movl	%eax, %ecx
	shrl	$2, %ecx
	xorl	%esi, %ecx
	movl	%eax, %esi
	shrl	$5, %esi
	xorl	%esi, %ecx
	movl	%eax, %esi
	shrl	$7, %esi
	xorl	%esi, %ecx
	movl	%eax, %esi
	shrl	$8, %esi
	xorl	%esi, %ecx
	movl	%eax, %esi
	addl	%eax, %eax
	shrl	$9, %esi
	andl	$1023, %eax
	xorl	%esi, %ecx
	andl	$1, %ecx
	orl	%ecx, %eax
	cmpq	%r15, %rdi
	jne	.L6
	movl	$4092, %edx
	xorl	%esi, %esi
	movq	%r14, %rdi
	call	memset
	movq	16(%rsp), %rax
	xorl	%r11d, %r11d
	movq	(%rax), %r10
.L7:
	movl	%r11d, %esi
	leaq	48(%rsp), %rcx
	xorl	%edi, %edi
	.p2align 5
	.p2align 4
	.p2align 3
.L8:
	movl	%esi, %eax
	xorl	%edx, %edx
	addq	$4, %rcx
	addl	$1, %esi
	divl	%ebx
	movl	(%r10,%rdx,4), %eax
	imull	-4(%rcx), %eax
	addl	%eax, %edi
	cmpq	%r15, %rcx
	jne	.L8
	movl	%edi, (%r14,%r11,4)
	addq	$1, %r11
	cmpq	$1023, %r11
	jne	.L7
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
	xorl	%edi, %edi
	xorl	%edx, %edx
	movapd	%xmm1, %xmm2
.L9:
	movl	(%r14,%rax,4), %esi
	pxor	%xmm0, %xmm0
	movl	%esi, %ecx
	cvtsi2sdl	%esi, %xmm0
	addsd	%xmm0, %xmm2
	mulsd	%xmm0, %xmm0
	negl	%ecx
	cmovs	%esi, %ecx
	cmpl	%edi, %ecx
	cmovg	%eax, %edx
	cmovg	%ecx, %edi
	addq	$1, %rax
	addsd	%xmm0, %xmm1
	cmpq	$1023, %rax
	jne	.L9
	divsd	.LC1(%rip), %xmm2
	movapd	%xmm2, %xmm0
	divsd	.LC1(%rip), %xmm1
	pxor	%xmm3, %xmm3
	mulsd	%xmm2, %xmm0
	subsd	%xmm0, %xmm1
	movapd	%xmm1, %xmm0
	cmpnltsd	%xmm3, %xmm0
	andpd	%xmm1, %xmm0
	sqrtsd	%xmm0, %xmm0
	comisd	%xmm3, %xmm0
	jbe	.L13
	pxor	%xmm1, %xmm1
	cvtsi2sdl	%edi, %xmm1
	subsd	%xmm2, %xmm1
	divsd	%xmm0, %xmm1
	comisd	.LC2(%rip), %xmm1
	jb	.L13
	movl	%edx, %eax
	xorl	%esi, %esi
	movq	8(%rbp), %r11
	movl	4144(%rsp,%rax,4), %eax
	testl	%eax, %eax
	movq	16(%rbp), %rax
	setg	%sil
	movq	%rax, (%rsp)
	cmpq	%rax, %r11
	je	.L16
	movl	%r12d, (%r11)
	addq	$12, %r11
	movl	%esi, -8(%r11)
	movl	%edx, -4(%r11)
	movq	%r11, 8(%rbp)
.L13:
	addq	$1, %r12
	cmpq	$25, %r12
	jne	.L20
	addq	$8248, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%rbp, %rax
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
.L16:
	.cfi_restore_state
	movabsq	$-6148914691236517205, %rax
	movq	0(%rbp), %r10
	subq	%r10, %r11
	movq	%r11, %rcx
	sarq	$2, %rcx
	imulq	%rax, %rcx
	movabsq	$768614336404564650, %rax
	cmpq	%rax, %rcx
	je	.L40
	testq	%rcx, %rcx
	movl	$1, %eax
	movl	%esi, 44(%rsp)
	cmovne	%rcx, %rax
	movl	%edx, 40(%rsp)
	movq	%r11, 32(%rsp)
	addq	%rcx, %rax
	movq	%r10, 24(%rsp)
	movabsq	$768614336404564650, %rcx
	cmpq	%rcx, %rax
	cmova	%rcx, %rax
	leaq	(%rax,%rax,2), %r13
	leaq	0(,%r13,4), %rax
	movq	%rax, %rdi
	movq	%rax, 8(%rsp)
	call	_Znwm
.LEHE0:
	movq	32(%rsp), %r11
	movl	44(%rsp), %esi
	movq	%rax, %r13
	movl	40(%rsp), %edx
	movq	24(%rsp), %r10
	testq	%r11, %r11
	movl	%r12d, (%rax,%r11)
	movl	%esi, 4(%rax,%r11)
	movl	%edx, 8(%rax,%r11)
	je	.L18
	movq	%r11, %rdx
	movq	%r10, %rsi
	movq	%rax, %rdi
	call	memcpy
	movq	32(%rsp), %r11
	movq	24(%rsp), %r10
.L18:
	leaq	12(%r13,%r11), %rax
	testq	%r10, %r10
	je	.L19
	movq	(%rsp), %rsi
	movq	%r10, %rdi
	movq	%rax, 24(%rsp)
	subq	%r10, %rsi
	call	_ZdlPvm
	movq	24(%rsp), %rax
.L19:
	movq	8(%rsp), %rcx
	movq	%r13, 0(%rbp)
	movq	%rax, 8(%rbp)
	addq	%r13, %rcx
	movq	%rcx, 16(%rbp)
	jmp	.L13
.L38:
	jmp	.L39
	.section	.gcc_except_table,"a",@progbits
.LLSDA3284:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE3284-.LLSDACSB3284
.LLSDACSB3284:
	.uleb128 .LEHB0-.LFB3284
	.uleb128 .LEHE0-.LEHB0
	.uleb128 .L38-.LFB3284
	.uleb128 0
.LLSDACSE3284:
	.text
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x3,__gxx_personality_v0
	.cfi_lsda 0x3,.LLSDAC3284
	.type	_ZN12_GLOBAL__N_1L6decodeERKSt6vectorIiSaIiEE.cold, @function
_ZN12_GLOBAL__N_1L6decodeERKSt6vectorIiSaIiEE.cold:
.LFSB3284:
.L40:
	.cfi_def_cfa_offset 8304
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	movl	$.LC3, %edi
.LEHB1:
	call	_ZSt20__throw_length_errorPKc
.LEHE1:
.L24:
.L39:
	movq	0(%rbp), %rdi
	movq	16(%rbp), %rsi
	movq	%rax, %rbx
	call	_ZNSt12_Vector_baseIN12_GLOBAL__N_19DetectionESaIS1_EED2Ev.isra.0
	movq	%rbx, %rdi
.LEHB2:
	call	_Unwind_Resume
.LEHE2:
	.cfi_endproc
.LFE3284:
	.section	.gcc_except_table
.LLSDAC3284:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC3284-.LLSDACSBC3284
.LLSDACSBC3284:
	.uleb128 .LEHB1-.LCOLDB5
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L24-.LCOLDB5
	.uleb128 0
	.uleb128 .LEHB2-.LCOLDB5
	.uleb128 .LEHE2-.LEHB2
	.uleb128 0
	.uleb128 0
.LLSDACSEC3284:
	.section	.text.unlikely
	.text
	.size	_ZN12_GLOBAL__N_1L6decodeERKSt6vectorIiSaIiEE, .-_ZN12_GLOBAL__N_1L6decodeERKSt6vectorIiSaIiEE
	.section	.text.unlikely
	.size	_ZN12_GLOBAL__N_1L6decodeERKSt6vectorIiSaIiEE.cold, .-_ZN12_GLOBAL__N_1L6decodeERKSt6vectorIiSaIiEE.cold
.LCOLDE5:
	.text
.LHOTE5:
	.section	.rodata.str1.1
.LC6:
	.string	"basic_string::append"
	.section	.text.unlikely
	.type	_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEPKS5_RKS8_.isra.0, @function
_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEPKS5_RKS8_.isra.0:
.LFB4255:
	.cfi_startproc
	.cfi_personality 0x3,__gxx_personality_v0
	.cfi_lsda 0x3,.LLSDA4255
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movq	%rsi, %r15
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movq	%rdx, %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	movq	%rcx, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rdi, %rbx
	movq	%rsi, %rdi
	pushq	%r8
	.cfi_def_cfa_offset 64
	call	strlen
	xorl	%r9d, %r9d
	movb	$0, 16(%rbx)
	movq	%rbx, %rdi
	movq	%rax, %r13
	leaq	16(%rbx), %rax
	movq	%r9, 8(%rbx)
	movq	%rax, (%rbx)
	leaq	0(%r13,%r12), %rsi
.LEHB3:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEm
	movabsq	$9223372036854775806, %rbp
	movq	%rbp, %rax
	subq	8(%rbx), %rax
	cmpq	%r13, %rax
	jnb	.L44
	movl	$.LC6, %edi
	call	_ZSt20__throw_length_errorPKc
.L44:
	movq	%r13, %rdx
	movq	%r15, %rsi
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm
	subq	8(%rbx), %rbp
	cmpq	%r12, %rbp
	jnb	.L45
	movl	$.LC6, %edi
	call	_ZSt20__throw_length_errorPKc
.L45:
	movq	%r12, %rdx
	movq	%r14, %rsi
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm
.LEHE3:
	popq	%rdx
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%rbx, %rax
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
.L48:
	.cfi_restore_state
	movq	%rax, %rbp
.L47:
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%rbp, %rdi
.LEHB4:
	call	_Unwind_Resume
.LEHE4:
	.cfi_endproc
.LFE4255:
	.section	.gcc_except_table
.LLSDA4255:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE4255-.LLSDACSB4255
.LLSDACSB4255:
	.uleb128 .LEHB3-.LFB4255
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L48-.LFB4255
	.uleb128 0
	.uleb128 .LEHB4-.LFB4255
	.uleb128 .LEHE4-.LEHB4
	.uleb128 0
	.uleb128 0
.LLSDACSE4255:
	.section	.text.unlikely
	.size	_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEPKS5_RKS8_.isra.0, .-_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEPKS5_RKS8_.isra.0
	.section	.text._ZNSt12_Vector_baseIiSaIiEED2Ev,"axG",@progbits,_ZNSt12_Vector_baseIiSaIiEED5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt12_Vector_baseIiSaIiEED2Ev
	.type	_ZNSt12_Vector_baseIiSaIiEED2Ev, @function
_ZNSt12_Vector_baseIiSaIiEED2Ev:
.LFB3674:
	.cfi_startproc
	movq	%rdi, %rax
	movq	(%rdi), %rdi
	testq	%rdi, %rdi
	je	.L51
	movq	16(%rax), %rsi
	subq	%rdi, %rsi
	jmp	_ZdlPvm
	.p2align 4,,10
	.p2align 3
.L51:
	ret
	.cfi_endproc
.LFE3674:
	.size	_ZNSt12_Vector_baseIiSaIiEED2Ev, .-_ZNSt12_Vector_baseIiSaIiEED2Ev
	.weak	_ZNSt12_Vector_baseIiSaIiEED1Ev
	.set	_ZNSt12_Vector_baseIiSaIiEED1Ev,_ZNSt12_Vector_baseIiSaIiEED2Ev
	.section	.rodata.str1.1
.LC7:
	.string	"Aufruf: "
.LC8:
	.string	" <summensignal.txt>\n"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC9:
	.string	"basic_string: construction from null is not valid"
	.align 8
.LC10:
	.string	"Datei kann nicht geoeffnet werden: "
	.section	.rodata.str1.1
.LC11:
	.string	"Datei enthaelt keine Werte: "
	.section	.rodata.str1.8
	.align 8
.LC12:
	.string	"Fehler: Summensignal muss mindestens "
	.section	.rodata.str1.1
.LC13:
	.string	" Chips enthalten (Datei hat "
.LC14:
	.string	").\n"
.LC15:
	.string	"[Timing] loadSignal: "
.LC17:
	.string	" ms\n"
.LC18:
	.string	"[Timing] decode: "
.LC19:
	.string	"Satellite "
.LC20:
	.string	" has sent bit "
.LC21:
	.string	" (delta = "
.LC22:
	.string	")\n"
	.section	.rodata.str1.8
	.align 8
.LC23:
	.string	"Kein Satellitensignal erkannt.\n"
	.section	.rodata.str1.1
.LC24:
	.string	"Fehler: "
	.section	.text.unlikely
.LCOLDB25:
	.section	.text.startup,"ax",@progbits
.LHOTB25:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB3301:
	.cfi_startproc
	.cfi_personality 0x3,__gxx_personality_v0
	.cfi_lsda 0x3,.LLSDA3301
	subq	$728, %rsp
	.cfi_def_cfa_offset 736
	movq	%rbx, 680(%rsp)
	.cfi_offset 3, -56
	movq	%rsi, %rbx
	movq	%rbp, 688(%rsp)
	movq	%r13, 704(%rsp)
	movq	%r14, 712(%rsp)
	movq	%r15, 720(%rsp)
	cmpl	$2, %edi
	.cfi_offset 6, -48
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	je	.L54
	movl	$8, %edx
	movl	$.LC7, %esi
	movl	$_ZSt4cerr, %edi
.LEHB5:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
	movq	(%rbx), %rsi
	movl	$_ZSt4cerr, %edi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movl	$20, %edx
	movl	$.LC8, %esi
	movq	%rax, %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.LEHE5:
.L55:
	movl	$1, 12(%rsp)
.L53:
	movl	12(%rsp), %eax
	movq	680(%rsp), %rbx
	movq	688(%rsp), %rbp
	movq	704(%rsp), %r13
	movq	712(%rsp), %r14
	movq	720(%rsp), %r15
	addq	$728, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L54:
	.cfi_restore_state
	movq	%r12, 696(%rsp)
	.cfi_offset 12, -40
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	movq	8(%rbx), %r12
	movq	%rax, 24(%rsp)
	leaq	96(%rsp), %rax
	movq	%rax, 80(%rsp)
	testq	%r12, %r12
	je	.L131
	movq	%r12, %rdi
	call	strlen
	movq	%rax, 144(%rsp)
	movq	%rax, %rbx
	cmpq	$15, %rax
	ja	.L138
	cmpq	$1, %rax
	jne	.L59
	movzbl	(%r12), %eax
	leaq	144(%rsp), %rbp
	movb	%al, 96(%rsp)
.L60:
	movq	144(%rsp), %rax
	movq	80(%rsp), %rdx
	leaq	400(%rsp), %rdi
	movb	$0, (%rdx,%rax)
	movq	%rax, 88(%rsp)
	call	_ZNSt8ios_baseC2Ev
	movq	_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE+8(%rip), %r13
	xorl	%esi, %esi
	xorl	%edi, %edi
	pxor	%xmm0, %xmm0
	movq	_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE+16(%rip), %rcx
	movw	$0, 624(%rsp)
	movups	%xmm0, 632(%rsp)
	movups	%xmm0, 648(%rsp)
	movq	-24(%r13), %rax
	movq	%rsi, 616(%rsp)
	xorl	%esi, %esi
	movq	$_ZTVSt9basic_iosIcSt11char_traitsIcEE+16, 400(%rsp)
	movq	%r13, 144(%rsp)
	movq	%rcx, 144(%rsp,%rax)
	movq	%rdi, 152(%rsp)
	movq	-24(%r13), %rdi
	addq	%rbp, %rdi
.LEHB6:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
.LEHE6:
	leaq	160(%rsp), %rdi
	movq	$_ZTVSt14basic_ifstreamIcSt11char_traitsIcEE+24, 144(%rsp)
	movq	$_ZTVSt14basic_ifstreamIcSt11char_traitsIcEE+64, 400(%rsp)
.LEHB7:
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEEC1Ev
.LEHE7:
	leaq	160(%rsp), %rsi
	leaq	400(%rsp), %rdi
.LEHB8:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
	movq	80(%rsp), %rsi
	movl	$8, %edx
	leaq	160(%rsp), %rdi
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode
	movq	144(%rsp), %rdx
	movq	-24(%rdx), %rdi
	addq	%rbp, %rdi
	testq	%rax, %rax
	je	.L139
	xorl	%esi, %esi
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.LEHE8:
.L62:
	movl	432(%rsp), %eax
	andl	$5, %eax
	movl	%eax, 12(%rsp)
	jne	.L140
	xorl	%edx, %edx
	pxor	%xmm0, %xmm0
	movq	%rdx, 64(%rsp)
	movaps	%xmm0, 48(%rsp)
.L69:
	leaq	44(%rsp), %rsi
	movq	%rbp, %rdi
.LEHB9:
	call	_ZNSirsERi
	movq	(%rax), %rdx
	movq	-24(%rdx), %rdx
	testb	$5, 32(%rax,%rdx)
	jne	.L141
.L75:
	movq	56(%rsp), %rax
	movq	64(%rsp), %r12
	cmpq	%r12, %rax
	je	.L70
	movl	44(%rsp), %edx
	addq	$4, %rax
	leaq	44(%rsp), %rsi
	movq	%rbp, %rdi
	movl	%edx, -4(%rax)
	movq	%rax, 56(%rsp)
	call	_ZNSirsERi
.LEHE9:
	movq	(%rax), %rdx
	movq	-24(%rdx), %rdx
	testb	$5, 32(%rax,%rdx)
	je	.L75
.L141:
	movq	56(%rsp), %rbx
	movq	48(%rsp), %r15
	cmpq	%r15, %rbx
	je	.L133
	leaq	160(%rsp), %rdi
	movq	$_ZTVSt14basic_ifstreamIcSt11char_traitsIcEE+24, 144(%rsp)
	movq	$_ZTVSt14basic_ifstreamIcSt11char_traitsIcEE+64, 400(%rsp)
	movq	$_ZTVSt13basic_filebufIcSt11char_traitsIcEE+16, 160(%rsp)
.LEHB10:
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEE5closeEv
.LEHE10:
.L80:
	leaq	264(%rsp), %rdi
	call	_ZNSt12__basic_fileIcED1Ev
	leaq	216(%rsp), %rdi
	movq	$_ZTVSt15basic_streambufIcSt11char_traitsIcEE+16, 160(%rsp)
	call	_ZNSt6localeD1Ev
	movq	-24(%r13), %rax
	movq	_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE+16(%rip), %rcx
	movq	%r13, 144(%rsp)
	leaq	400(%rsp), %rdi
	movq	%rcx, 144(%rsp,%rax)
	xorl	%eax, %eax
	movq	%rax, 152(%rsp)
	movq	$_ZTVSt9basic_iosIcSt11char_traitsIcEE+16, 400(%rsp)
	call	_ZNSt8ios_baseD2Ev
	movq	80(%rsp), %rdi
	leaq	96(%rsp), %rax
	cmpq	%rax, %rdi
	je	.L77
	movq	96(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm
.L77:
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	subq	%r15, %rbx
	movq	%rax, %r14
	cmpq	$4088, %rbx
	jle	.L142
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	leaq	48(%rsp), %r13
	movq	%rbp, %rdi
	movq	%r13, %rsi
	movq	%rax, %rbx
.LEHB11:
	call	_ZN12_GLOBAL__N_1L6decodeERKSt6vectorIiSaIiEE
.LEHE11:
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	movl	$.LC15, %esi
	movl	$_ZSt4cerr, %edi
	movq	%rax, %rbp
.LEHB12:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	subq	24(%rsp), %r14
	pxor	%xmm0, %xmm0
	movq	%rax, %rdi
	cvtsi2sdq	%r14, %xmm0
	divsd	.LC16(%rip), %xmm0
	call	_ZNSo9_M_insertIdEERSoT_
	movl	$.LC17, %esi
	movq	%rax, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movl	$.LC18, %esi
	movl	$_ZSt4cerr, %edi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	subq	%rbx, %rbp
	pxor	%xmm0, %xmm0
	movq	%rax, %rdi
	cvtsi2sdq	%rbp, %xmm0
	divsd	.LC16(%rip), %xmm0
	call	_ZNSo9_M_insertIdEERSoT_
	movl	$.LC17, %esi
	movq	%rax, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movq	144(%rsp), %r12
	movq	152(%rsp), %rbp
	cmpq	%r12, %rbp
	je	.L89
	movq	%r12, %rbx
	.p2align 4
	.p2align 3
.L90:
	movl	$10, %edx
	movl	$.LC19, %esi
	movl	$_ZSt4cout, %edi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
	movl	(%rbx), %esi
	movl	$_ZSt4cout, %edi
	call	_ZNSolsEi
	movl	$14, %edx
	movl	$.LC20, %esi
	movq	%rax, %rdi
	movq	%rax, %r14
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
	movl	4(%rbx), %esi
	movq	%r14, %rdi
	call	_ZNSolsEi
	movl	$10, %edx
	movl	$.LC21, %esi
	movq	%rax, %rdi
	movq	%rax, %r14
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
	movl	8(%rbx), %esi
	movq	%r14, %rdi
	call	_ZNSolsEi
	movl	$2, %edx
	movl	$.LC22, %esi
	movq	%rax, %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.LEHE12:
	addq	$12, %rbx
	cmpq	%rbx, %rbp
	jne	.L90
.L91:
	movq	160(%rsp), %rsi
	movq	%r12, %rdi
	call	_ZNSt12_Vector_baseIN12_GLOBAL__N_19DetectionESaIS1_EED2Ev.isra.0
	testq	%r15, %r15
	je	.L137
	movq	64(%rsp), %rsi
	movq	%r15, %rdi
	subq	%r15, %rsi
	call	_ZdlPvm
	movq	696(%rsp), %r12
	.cfi_remember_state
	.cfi_restore 12
	jmp	.L53
.L59:
	.cfi_restore_state
	leaq	144(%rsp), %rbp
	testq	%rax, %rax
	je	.L60
	leaq	96(%rsp), %rdi
	jmp	.L58
.L138:
	leaq	144(%rsp), %rbp
	xorl	%edx, %edx
	leaq	80(%rsp), %rdi
	movq	%rbp, %rsi
.LEHB13:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm
.LEHE13:
	movq	%rax, 80(%rsp)
	movq	%rax, %rdi
	movq	144(%rsp), %rax
	movq	%rax, 96(%rsp)
.L58:
	movq	%rbx, %rdx
	movq	%r12, %rsi
	call	memcpy
	jmp	.L60
	.p2align 4,,10
	.p2align 3
.L70:
	movabsq	$2305843009213693951, %rcx
	movq	48(%rsp), %r14
	subq	%r14, %rax
	movq	%rax, %rdx
	sarq	$2, %rax
	cmpq	%rcx, %rax
	je	.L132
	testq	%rax, %rax
	movl	$1, %ebx
	movq	%rdx, 16(%rsp)
	cmovne	%rax, %rbx
	addq	%rax, %rbx
	movabsq	$2305843009213693951, %rax
	cmpq	%rax, %rbx
	cmova	%rax, %rbx
	salq	$2, %rbx
	movq	%rbx, %rdi
.LEHB14:
	call	_Znwm
.LEHE14:
	movq	%rax, %r15
	movq	16(%rsp), %rdx
	movl	44(%rsp), %eax
	movl	%eax, (%r15,%rdx)
	testq	%rdx, %rdx
	je	.L73
	movq	%r14, %rsi
	movq	%r15, %rdi
	call	memcpy
	movq	16(%rsp), %rdx
.L73:
	leaq	4(%r15,%rdx), %rax
	testq	%r14, %r14
	je	.L74
	movq	%r12, %rsi
	movq	%r14, %rdi
	movq	%rax, 16(%rsp)
	subq	%r14, %rsi
	call	_ZdlPvm
	movq	16(%rsp), %rax
.L74:
	leaq	(%r15,%rbx), %r9
	movq	%r15, 48(%rsp)
	movq	%rax, 56(%rsp)
	movq	%r9, 64(%rsp)
	jmp	.L69
.L142:
	movl	$.LC12, %esi
	movl	$_ZSt4cerr, %edi
	leaq	48(%rsp), %r13
.LEHB15:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movl	$1023, %esi
	movq	%rax, %rdi
	call	_ZNSolsEi
	movl	$.LC13, %esi
	movq	%rax, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	sarq	$2, %rbx
	movq	%rax, %rdi
	movq	%rbx, %rsi
	call	_ZNSo9_M_insertImEERSoT_
	movl	$.LC14, %esi
	movq	%rax, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.LEHE15:
	movq	%r13, %rdi
	call	_ZNSt12_Vector_baseIiSaIiEED2Ev
	movq	696(%rsp), %r12
	.cfi_remember_state
	.cfi_restore 12
	jmp	.L55
.L137:
	.cfi_restore_state
	movq	696(%rsp), %r12
	.cfi_remember_state
	.cfi_restore 12
	jmp	.L53
.L139:
	.cfi_restore_state
	movl	32(%rdi), %esi
	orl	$4, %esi
.LEHB16:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.LEHE16:
	jmp	.L62
.L89:
	movl	$.LC23, %esi
	movl	$_ZSt4cerr, %edi
.LEHB17:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.LEHE17:
	jmp	.L91
.L129:
	jmp	.L130
.L140:
	jmp	.L63
.L112:
	movq	%rax, %rbx
	movq	%rdx, %r12
	jmp	.L65
.L111:
	movq	%rax, %rbx
	movq	%rdx, %r12
	jmp	.L66
.L110:
	movq	%rax, %rbx
	movq	%rdx, %r12
	jmp	.L67
.L102:
	movq	%rax, %rbx
	movq	%rdx, %rbp
	jmp	.L94
.L101:
	movq	%rax, %rbx
	movq	%rdx, %rbp
	jmp	.L95
.L113:
	jmp	.L79
.L127:
	jmp	.L128
	.section	.gcc_except_table
	.align 4
.LLSDA3301:
	.byte	0xff
	.byte	0x3
	.uleb128 .LLSDATT3301-.LLSDATTD3301
.LLSDATTD3301:
	.byte	0x1
	.uleb128 .LLSDACSE3301-.LLSDACSB3301
.LLSDACSB3301:
	.uleb128 .LEHB5-.LFB3301
	.uleb128 .LEHE5-.LEHB5
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB6-.LFB3301
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L110-.LFB3301
	.uleb128 0x3
	.uleb128 .LEHB7-.LFB3301
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L111-.LFB3301
	.uleb128 0x3
	.uleb128 .LEHB8-.LFB3301
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L112-.LFB3301
	.uleb128 0x3
	.uleb128 .LEHB9-.LFB3301
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L129-.LFB3301
	.uleb128 0x3
	.uleb128 .LEHB10-.LFB3301
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L113-.LFB3301
	.uleb128 0x5
	.uleb128 .LEHB11-.LFB3301
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L101-.LFB3301
	.uleb128 0x3
	.uleb128 .LEHB12-.LFB3301
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L102-.LFB3301
	.uleb128 0x3
	.uleb128 .LEHB13-.LFB3301
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L127-.LFB3301
	.uleb128 0x1
	.uleb128 .LEHB14-.LFB3301
	.uleb128 .LEHE14-.LEHB14
	.uleb128 .L129-.LFB3301
	.uleb128 0x3
	.uleb128 .LEHB15-.LFB3301
	.uleb128 .LEHE15-.LEHB15
	.uleb128 .L101-.LFB3301
	.uleb128 0x3
	.uleb128 .LEHB16-.LFB3301
	.uleb128 .LEHE16-.LEHB16
	.uleb128 .L112-.LFB3301
	.uleb128 0x3
	.uleb128 .LEHB17-.LFB3301
	.uleb128 .LEHE17-.LEHB17
	.uleb128 .L102-.LFB3301
	.uleb128 0x3
.LLSDACSE3301:
	.byte	0x1
	.byte	0
	.byte	0
	.byte	0x7d
	.byte	0x2
	.byte	0
	.align 4
	.long	0

	.long	_ZTISt9exception
.LLSDATT3301:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x3,__gxx_personality_v0
	.cfi_lsda 0x3,.LLSDAC3301
	.type	main.cold, @function
main.cold:
.LFSB3301:
	nop
.L105:
	.cfi_def_cfa_offset 736
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
.L130:
	movq	%rax, %rbx
	movq	%rdx, %r12
.L86:
	leaq	48(%rsp), %rdi
	call	_ZNSt12_Vector_baseIiSaIiEED2Ev
.L83:
	movq	%rbp, %rdi
	call	_ZNSt14basic_ifstreamIcSt11char_traitsIcEED1Ev
.L68:
	leaq	80(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%rbx, %rdi
	movq	%r12, %rax
.L93:
	subq	$1, %rax
	jne	.L143
	call	__cxa_begin_catch
	movl	$.LC24, %esi
	movl	$_ZSt4cerr, %edi
	movq	%rax, %rbx
.LEHB18:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movq	%rax, %rbp
	movq	(%rbx), %rax
	movq	%rbx, %rdi
	call	*16(%rax)
	movq	%rbp, %rdi
	movq	%rax, %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movb	$10, 144(%rsp)
	movq	%rax, %rdi
	movq	(%rax), %rax
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	jne	.L144
	movl	$10, %esi
	call	_ZNSo3putEc
.LEHE18:
.L98:
	call	__cxa_end_catch
	movq	696(%rsp), %r12
	.cfi_remember_state
	.cfi_restore 12
	jmp	.L55
.L63:
	.cfi_restore_state
	movl	$16, %edi
	call	__cxa_allocate_exception
	movq	88(%rsp), %rcx
	movq	80(%rsp), %rdx
	movl	$.LC10, %esi
	leaq	112(%rsp), %rdi
	movq	%rax, %r13
.LEHB19:
	call	_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEPKS5_RKS8_.isra.0
.LEHE19:
	leaq	112(%rsp), %rsi
	movq	%r13, %rdi
.LEHB20:
	call	_ZNSt13runtime_errorC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.LEHE20:
	leaq	112(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$_ZNSt13runtime_errorD1Ev, %edx
	movl	$_ZTISt13runtime_error, %esi
	movq	%r13, %rdi
.LEHB21:
	call	__cxa_throw
.LEHE21:
.L104:
	movq	%rax, %rbx
	movq	%rdx, %r12
	jmp	.L83
.L109:
	leaq	112(%rsp), %rdi
	movq	%rax, %rbx
	movq	%rdx, %r12
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L82:
	movq	%r13, %rdi
	call	__cxa_free_exception
	jmp	.L83
.L108:
	movq	%rax, %rbx
	movq	%rdx, %r12
	jmp	.L82
.L65:
	leaq	160(%rsp), %rdi
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEED1Ev
.L66:
	movq	-24(%r13), %rax
	movq	_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE+16(%rip), %rcx
	movq	%r13, 144(%rsp)
	movq	%rcx, 144(%rsp,%rax)
	xorl	%ecx, %ecx
	movq	%rcx, 152(%rsp)
.L67:
	leaq	400(%rsp), %rdi
	movq	$_ZTVSt9basic_iosIcSt11char_traitsIcEE+16, 400(%rsp)
	call	_ZNSt8ios_baseD2Ev
	jmp	.L68
.L143:
.LEHB22:
	call	_Unwind_Resume
.LEHE22:
.L144:
	leaq	144(%rsp), %rsi
	movl	$1, %edx
.LEHB23:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.LEHE23:
	jmp	.L98
.L103:
	movq	%rax, %rbx
	call	__cxa_end_catch
	movq	%rbx, %rdi
.LEHB24:
	call	_Unwind_Resume
.LEHE24:
.L131:
	movl	$.LC9, %edi
.LEHB25:
	call	_ZSt19__throw_logic_errorPKc
.LEHE25:
.L100:
.L128:
	movq	%rax, %rdi
	movq	%rdx, %rax
	jmp	.L93
.L94:
	movq	160(%rsp), %rsi
	movq	144(%rsp), %rdi
	call	_ZNSt12_Vector_baseIN12_GLOBAL__N_19DetectionESaIS1_EED2Ev.isra.0
.L95:
	movq	%r13, %rdi
	call	_ZNSt12_Vector_baseIiSaIiEED2Ev
	movq	%rbx, %rdi
	movq	%rbp, %rax
	jmp	.L93
.L133:
	movl	$16, %edi
	call	__cxa_allocate_exception
	movq	88(%rsp), %rcx
	movq	80(%rsp), %rdx
	movl	$.LC11, %esi
	leaq	112(%rsp), %rdi
	movq	%rax, %r13
.LEHB26:
	call	_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEPKS5_RKS8_.isra.0
.LEHE26:
	leaq	112(%rsp), %rsi
	movq	%r13, %rdi
.LEHB27:
	call	_ZNSt13runtime_errorC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.LEHE27:
	leaq	112(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$_ZNSt13runtime_errorD1Ev, %edx
	movl	$_ZTISt13runtime_error, %esi
	movq	%r13, %rdi
.LEHB28:
	call	__cxa_throw
.LEHE28:
.L79:
	movq	%rax, %rdi
	call	__cxa_begin_catch
	call	__cxa_end_catch
	jmp	.L80
.L107:
	leaq	112(%rsp), %rdi
	movq	%rax, %rbx
	movq	%rdx, %r12
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L85:
	movq	%r13, %rdi
	call	__cxa_free_exception
	jmp	.L86
.L106:
	movq	%rax, %rbx
	movq	%rdx, %r12
	jmp	.L85
.L132:
	movl	$.LC3, %edi
.LEHB29:
	call	_ZSt20__throw_length_errorPKc
.LEHE29:
	.cfi_endproc
.LFE3301:
	.section	.gcc_except_table
	.align 4
.LLSDAC3301:
	.byte	0xff
	.byte	0x3
	.uleb128 .LLSDATTC3301-.LLSDATTDC3301
.LLSDATTDC3301:
	.byte	0x1
	.uleb128 .LLSDACSEC3301-.LLSDACSBC3301
.LLSDACSBC3301:
	.uleb128 .LEHB18-.LCOLDB25
	.uleb128 .LEHE18-.LEHB18
	.uleb128 .L103-.LCOLDB25
	.uleb128 0
	.uleb128 .LEHB19-.LCOLDB25
	.uleb128 .LEHE19-.LEHB19
	.uleb128 .L108-.LCOLDB25
	.uleb128 0x3
	.uleb128 .LEHB20-.LCOLDB25
	.uleb128 .LEHE20-.LEHB20
	.uleb128 .L109-.LCOLDB25
	.uleb128 0x3
	.uleb128 .LEHB21-.LCOLDB25
	.uleb128 .LEHE21-.LEHB21
	.uleb128 .L104-.LCOLDB25
	.uleb128 0x3
	.uleb128 .LEHB22-.LCOLDB25
	.uleb128 .LEHE22-.LEHB22
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB23-.LCOLDB25
	.uleb128 .LEHE23-.LEHB23
	.uleb128 .L103-.LCOLDB25
	.uleb128 0
	.uleb128 .LEHB24-.LCOLDB25
	.uleb128 .LEHE24-.LEHB24
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB25-.LCOLDB25
	.uleb128 .LEHE25-.LEHB25
	.uleb128 .L100-.LCOLDB25
	.uleb128 0x1
	.uleb128 .LEHB26-.LCOLDB25
	.uleb128 .LEHE26-.LEHB26
	.uleb128 .L106-.LCOLDB25
	.uleb128 0x3
	.uleb128 .LEHB27-.LCOLDB25
	.uleb128 .LEHE27-.LEHB27
	.uleb128 .L107-.LCOLDB25
	.uleb128 0x3
	.uleb128 .LEHB28-.LCOLDB25
	.uleb128 .LEHE28-.LEHB28
	.uleb128 .L105-.LCOLDB25
	.uleb128 0x3
	.uleb128 .LEHB29-.LCOLDB25
	.uleb128 .LEHE29-.LEHB29
	.uleb128 .L105-.LCOLDB25
	.uleb128 0x3
.LLSDACSEC3301:
	.byte	0x1
	.byte	0
	.byte	0
	.byte	0x7d
	.byte	0x2
	.byte	0
	.align 4
	.long	0

	.long	_ZTISt9exception
.LLSDATTC3301:
	.section	.text.unlikely
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE25:
	.section	.text.startup
.LHOTE25:
	.section	.rodata
	.align 32
	.type	_ZN12_GLOBAL__N_1L8SAT_TAPSE, @object
	.size	_ZN12_GLOBAL__N_1L8SAT_TAPSE, 192
_ZN12_GLOBAL__N_1L8SAT_TAPSE:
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
.LC16:
	.long	0
	.long	1093567616
	.globl	__gxx_personality_v0
	.ident	"GCC: (GNU) 16.2.1 20261029 (Red Hat 16.2.1-3)"
	.section	.note.GNU-stack,"",@progbits
