	.file	"calculator.cpp"
	.intel_syntax noprefix
	.text
	.section	.text$_ZNKSt5ctypeIcE8do_widenEc,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNKSt5ctypeIcE8do_widenEc
	.def	_ZNKSt5ctypeIcE8do_widenEc;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNKSt5ctypeIcE8do_widenEc
_ZNKSt5ctypeIcE8do_widenEc:
.LFB1817:
	.seh_endprologue
	mov	eax, edx
	ret
	.seh_endproc
	.text
	.p2align 4
	.def	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_.isra.0;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_.isra.0
_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_.isra.0:
.LFB2623:
	push	rbx
	.seh_pushreg	rbx
	sub	rsp, 48
	.seh_stackalloc	48
	.seh_endprologue
	mov	rax, QWORD PTR [rcx]
	mov	rax, QWORD PTR -24[rax]
	mov	rbx, rcx
	mov	rcx, QWORD PTR 240[rcx+rax]
	test	rcx, rcx
	je	.L8
	cmp	BYTE PTR 56[rcx], 0
	je	.L5
	movsx	edx, BYTE PTR 67[rcx]
.L6:
	mov	rcx, rbx
	call	_ZNSo3putEc
	mov	rcx, rax
	add	rsp, 48
	pop	rbx
	jmp	_ZNSo5flushEv
.L5:
	mov	QWORD PTR 40[rsp], rcx
	call	_ZNKSt5ctypeIcE13_M_widen_initEv
	mov	rcx, QWORD PTR 40[rsp]
	mov	edx, 10
	lea	r8, _ZNKSt5ctypeIcE8do_widenEc[rip]
	mov	rax, QWORD PTR [rcx]
	mov	rax, QWORD PTR 48[rax]
	cmp	rax, r8
	je	.L6
	mov	edx, 10
	call	rax
	movsx	edx, al
	jmp	.L6
.L8:
	call	_ZSt16__throw_bad_castv
	nop
	.seh_endproc
	.section .rdata,"dr"
.LC0:
	.ascii "=== Basit Hesap Makinesi ===\0"
.LC1:
	.ascii "Islem seciniz (+, -, *, /): \0"
.LC2:
	.ascii "Birinci sayiyi girin: \0"
.LC3:
	.ascii "Ikinci sayiyi girin: \0"
.LC4:
	.ascii "\12Sonuc: \0"
.LC5:
	.ascii " + \0"
.LC6:
	.ascii " = \0"
.LC7:
	.ascii " - \0"
.LC8:
	.ascii " * \0"
.LC10:
	.ascii " / \0"
.LC11:
	.ascii "Hata! Sifira bolme yapilamaz.\0"
	.align 8
.LC12:
	.ascii "Hatali islem! Lutfen +, -, * veya / seciniz.\0"
	.section	.text.startup,"x"
	.p2align 4
	.globl	main
	.def	main;	.scl	2;	.type	32;	.endef
	.seh_proc	main
main:
.LFB2067:
	push	rsi
	.seh_pushreg	rsi
	push	rbx
	.seh_pushreg	rbx
	sub	rsp, 72
	.seh_stackalloc	72
	.seh_endprologue
	call	__main
	mov	rbx, QWORD PTR .refptr._ZSt4cout[rip]
	lea	rdx, .LC0[rip]
	mov	rcx, rbx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	mov	rcx, rax
	call	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_.isra.0
	lea	rdx, .LC1[rip]
	mov	rcx, rbx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	mov	rsi, QWORD PTR .refptr._ZSt3cin[rip]
	lea	rdx, 47[rsp]
	mov	rcx, rsi
	call	_ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_RS3_
	lea	rdx, .LC2[rip]
	mov	rcx, rbx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	lea	rdx, 48[rsp]
	mov	rcx, rsi
	call	_ZNSi10_M_extractIdEERSiRT_
	lea	rdx, .LC3[rip]
	mov	rcx, rbx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	lea	rdx, 56[rsp]
	mov	rcx, rsi
	call	_ZNSi10_M_extractIdEERSiRT_
	lea	rdx, .LC4[rip]
	mov	rcx, rbx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movzx	eax, BYTE PTR 47[rsp]
	cmp	al, 45
	je	.L10
	jg	.L11
	cmp	al, 42
	je	.L12
	cmp	al, 43
	jne	.L14
	movsd	xmm1, QWORD PTR 48[rsp]
	mov	rcx, rbx
	call	_ZNSo9_M_insertIdEERSoT_
	lea	rdx, .LC5[rip]
	mov	rcx, rax
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movsd	xmm1, QWORD PTR 56[rsp]
	mov	rcx, rax
	call	_ZNSo9_M_insertIdEERSoT_
	lea	rdx, .LC6[rip]
	mov	rcx, rax
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movsd	xmm1, QWORD PTR 48[rsp]
	addsd	xmm1, QWORD PTR 56[rsp]
	mov	rcx, rax
	call	_ZNSo9_M_insertIdEERSoT_
	mov	rcx, rax
	call	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_.isra.0
.L16:
	xor	eax, eax
	add	rsp, 72
	pop	rbx
	pop	rsi
	ret
.L11:
	cmp	al, 47
	jne	.L14
	pxor	xmm0, xmm0
	ucomisd	xmm0, QWORD PTR 56[rsp]
	jp	.L19
	je	.L17
.L19:
	movsd	xmm1, QWORD PTR 48[rsp]
	mov	rcx, rbx
	call	_ZNSo9_M_insertIdEERSoT_
	lea	rdx, .LC10[rip]
	mov	rcx, rax
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movsd	xmm1, QWORD PTR 56[rsp]
	mov	rcx, rax
	call	_ZNSo9_M_insertIdEERSoT_
	lea	rdx, .LC6[rip]
	mov	rcx, rax
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movsd	xmm1, QWORD PTR 48[rsp]
	divsd	xmm1, QWORD PTR 56[rsp]
	mov	rcx, rax
	call	_ZNSo9_M_insertIdEERSoT_
	mov	rcx, rax
	call	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_.isra.0
	jmp	.L16
.L14:
	mov	rcx, rbx
	lea	rdx, .LC12[rip]
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	mov	rcx, rax
	call	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_.isra.0
	jmp	.L16
.L10:
	movsd	xmm1, QWORD PTR 48[rsp]
	mov	rcx, rbx
	call	_ZNSo9_M_insertIdEERSoT_
	lea	rdx, .LC7[rip]
	mov	rcx, rax
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movsd	xmm1, QWORD PTR 56[rsp]
	mov	rcx, rax
	call	_ZNSo9_M_insertIdEERSoT_
	lea	rdx, .LC6[rip]
	mov	rcx, rax
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movsd	xmm1, QWORD PTR 48[rsp]
	subsd	xmm1, QWORD PTR 56[rsp]
	mov	rcx, rax
	call	_ZNSo9_M_insertIdEERSoT_
	mov	rcx, rax
	call	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_.isra.0
	jmp	.L16
.L12:
	movsd	xmm1, QWORD PTR 48[rsp]
	mov	rcx, rbx
	call	_ZNSo9_M_insertIdEERSoT_
	lea	rdx, .LC8[rip]
	mov	rcx, rax
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movsd	xmm1, QWORD PTR 56[rsp]
	mov	rcx, rax
	call	_ZNSo9_M_insertIdEERSoT_
	lea	rdx, .LC6[rip]
	mov	rcx, rax
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movsd	xmm1, QWORD PTR 48[rsp]
	mulsd	xmm1, QWORD PTR 56[rsp]
	mov	rcx, rax
	call	_ZNSo9_M_insertIdEERSoT_
	mov	rcx, rax
	call	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_.isra.0
	jmp	.L16
.L17:
	mov	rcx, rbx
	lea	rdx, .LC11[rip]
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	mov	rcx, rax
	call	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_.isra.0
	jmp	.L16
	.seh_endproc
	.def	__main;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (Rev8, Built by MSYS2 project) 15.2.0"
	.def	_ZNSo3putEc;	.scl	2;	.type	32;	.endef
	.def	_ZNSo5flushEv;	.scl	2;	.type	32;	.endef
	.def	_ZNKSt5ctypeIcE13_M_widen_initEv;	.scl	2;	.type	32;	.endef
	.def	_ZSt16__throw_bad_castv;	.scl	2;	.type	32;	.endef
	.def	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc;	.scl	2;	.type	32;	.endef
	.def	_ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_RS3_;	.scl	2;	.type	32;	.endef
	.def	_ZNSi10_M_extractIdEERSiRT_;	.scl	2;	.type	32;	.endef
	.def	_ZNSo9_M_insertIdEERSoT_;	.scl	2;	.type	32;	.endef
	.section	.rdata$.refptr._ZSt3cin, "dr"
	.p2align	3, 0
	.globl	.refptr._ZSt3cin
	.linkonce	discard
.refptr._ZSt3cin:
	.quad	_ZSt3cin
	.section	.rdata$.refptr._ZSt4cout, "dr"
	.p2align	3, 0
	.globl	.refptr._ZSt4cout
	.linkonce	discard
.refptr._ZSt4cout:
	.quad	_ZSt4cout
