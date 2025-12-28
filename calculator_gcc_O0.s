	.file	"calculator.cpp"
	.intel_syntax noprefix
	.text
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
	.text
	.globl	main
	.def	main;	.scl	2;	.type	32;	.endef
	.seh_proc	main
main:
.LFB2050:
	push	rbp
	.seh_pushreg	rbp
	mov	rbp, rsp
	.seh_setframe	rbp, 0
	sub	rsp, 64
	.seh_stackalloc	64
	.seh_endprologue
	call	__main
	lea	rdx, .LC0[rip]
	mov	rax, QWORD PTR .refptr._ZSt4cout[rip]
	mov	rcx, rax
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	mov	rcx, rax
	mov	rax, QWORD PTR .refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_[rip]
	mov	rdx, rax
	call	_ZNSolsEPFRSoS_E
	lea	rdx, .LC1[rip]
	mov	rax, QWORD PTR .refptr._ZSt4cout[rip]
	mov	rcx, rax
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	lea	rdx, -1[rbp]
	mov	rax, QWORD PTR .refptr._ZSt3cin[rip]
	mov	rcx, rax
	call	_ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_RS3_
	lea	rdx, .LC2[rip]
	mov	rax, QWORD PTR .refptr._ZSt4cout[rip]
	mov	rcx, rax
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	lea	rdx, -16[rbp]
	mov	rax, QWORD PTR .refptr._ZSt3cin[rip]
	mov	rcx, rax
	call	_ZNSirsERd
	lea	rdx, .LC3[rip]
	mov	rax, QWORD PTR .refptr._ZSt4cout[rip]
	mov	rcx, rax
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	lea	rdx, -24[rbp]
	mov	rax, QWORD PTR .refptr._ZSt3cin[rip]
	mov	rcx, rax
	call	_ZNSirsERd
	lea	rdx, .LC4[rip]
	mov	rax, QWORD PTR .refptr._ZSt4cout[rip]
	mov	rcx, rax
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movzx	eax, BYTE PTR -1[rbp]
	movsx	eax, al
	cmp	eax, 47
	je	.L2
	cmp	eax, 47
	jg	.L3
	cmp	eax, 45
	je	.L4
	cmp	eax, 45
	jg	.L3
	cmp	eax, 42
	je	.L5
	cmp	eax, 43
	jne	.L3
	movsd	xmm0, QWORD PTR -16[rbp]
	mov	rax, QWORD PTR .refptr._ZSt4cout[rip]
	movapd	xmm1, xmm0
	mov	rcx, rax
	call	_ZNSolsEd
	mov	rcx, rax
	lea	rax, .LC5[rip]
	mov	rdx, rax
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movsd	xmm0, QWORD PTR -24[rbp]
	movapd	xmm1, xmm0
	mov	rcx, rax
	call	_ZNSolsEd
	mov	rcx, rax
	lea	rax, .LC6[rip]
	mov	rdx, rax
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movsd	xmm1, QWORD PTR -16[rbp]
	movsd	xmm0, QWORD PTR -24[rbp]
	addsd	xmm0, xmm1
	movapd	xmm1, xmm0
	mov	rcx, rax
	call	_ZNSolsEd
	mov	rcx, rax
	mov	rax, QWORD PTR .refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_[rip]
	mov	rdx, rax
	call	_ZNSolsEPFRSoS_E
	jmp	.L6
.L4:
	movsd	xmm0, QWORD PTR -16[rbp]
	mov	rax, QWORD PTR .refptr._ZSt4cout[rip]
	movapd	xmm1, xmm0
	mov	rcx, rax
	call	_ZNSolsEd
	mov	rcx, rax
	lea	rax, .LC7[rip]
	mov	rdx, rax
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movsd	xmm0, QWORD PTR -24[rbp]
	movapd	xmm1, xmm0
	mov	rcx, rax
	call	_ZNSolsEd
	mov	rcx, rax
	lea	rax, .LC6[rip]
	mov	rdx, rax
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movsd	xmm0, QWORD PTR -16[rbp]
	movsd	xmm1, QWORD PTR -24[rbp]
	subsd	xmm0, xmm1
	movapd	xmm1, xmm0
	mov	rcx, rax
	call	_ZNSolsEd
	mov	rcx, rax
	mov	rax, QWORD PTR .refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_[rip]
	mov	rdx, rax
	call	_ZNSolsEPFRSoS_E
	jmp	.L6
.L5:
	movsd	xmm0, QWORD PTR -16[rbp]
	mov	rax, QWORD PTR .refptr._ZSt4cout[rip]
	movapd	xmm1, xmm0
	mov	rcx, rax
	call	_ZNSolsEd
	mov	rcx, rax
	lea	rax, .LC8[rip]
	mov	rdx, rax
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movsd	xmm0, QWORD PTR -24[rbp]
	movapd	xmm1, xmm0
	mov	rcx, rax
	call	_ZNSolsEd
	mov	rcx, rax
	lea	rax, .LC6[rip]
	mov	rdx, rax
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movsd	xmm1, QWORD PTR -16[rbp]
	movsd	xmm0, QWORD PTR -24[rbp]
	mulsd	xmm0, xmm1
	movapd	xmm1, xmm0
	mov	rcx, rax
	call	_ZNSolsEd
	mov	rcx, rax
	mov	rax, QWORD PTR .refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_[rip]
	mov	rdx, rax
	call	_ZNSolsEPFRSoS_E
	jmp	.L6
.L2:
	movsd	xmm0, QWORD PTR -24[rbp]
	pxor	xmm1, xmm1
	ucomisd	xmm0, xmm1
	jp	.L11
	pxor	xmm1, xmm1
	ucomisd	xmm0, xmm1
	je	.L7
.L11:
	movsd	xmm0, QWORD PTR -16[rbp]
	mov	rax, QWORD PTR .refptr._ZSt4cout[rip]
	movapd	xmm1, xmm0
	mov	rcx, rax
	call	_ZNSolsEd
	mov	rcx, rax
	lea	rax, .LC10[rip]
	mov	rdx, rax
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movsd	xmm0, QWORD PTR -24[rbp]
	movapd	xmm1, xmm0
	mov	rcx, rax
	call	_ZNSolsEd
	mov	rcx, rax
	lea	rax, .LC6[rip]
	mov	rdx, rax
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movsd	xmm0, QWORD PTR -16[rbp]
	movsd	xmm1, QWORD PTR -24[rbp]
	divsd	xmm0, xmm1
	movapd	xmm1, xmm0
	mov	rcx, rax
	call	_ZNSolsEd
	mov	rcx, rax
	mov	rax, QWORD PTR .refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_[rip]
	mov	rdx, rax
	call	_ZNSolsEPFRSoS_E
	jmp	.L6
.L7:
	lea	rdx, .LC11[rip]
	mov	rax, QWORD PTR .refptr._ZSt4cout[rip]
	mov	rcx, rax
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	mov	rcx, rax
	mov	rax, QWORD PTR .refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_[rip]
	mov	rdx, rax
	call	_ZNSolsEPFRSoS_E
	jmp	.L6
.L3:
	lea	rdx, .LC12[rip]
	mov	rax, QWORD PTR .refptr._ZSt4cout[rip]
	mov	rcx, rax
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	mov	rcx, rax
	mov	rax, QWORD PTR .refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_[rip]
	mov	rdx, rax
	call	_ZNSolsEPFRSoS_E
	nop
.L6:
	mov	eax, 0
	add	rsp, 64
	pop	rbp
	ret
	.seh_endproc
	.def	__main;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (Rev8, Built by MSYS2 project) 15.2.0"
	.def	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc;	.scl	2;	.type	32;	.endef
	.def	_ZNSolsEPFRSoS_E;	.scl	2;	.type	32;	.endef
	.def	_ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_RS3_;	.scl	2;	.type	32;	.endef
	.def	_ZNSirsERd;	.scl	2;	.type	32;	.endef
	.def	_ZNSolsEd;	.scl	2;	.type	32;	.endef
	.section	.rdata$.refptr._ZSt3cin, "dr"
	.p2align	3, 0
	.globl	.refptr._ZSt3cin
	.linkonce	discard
.refptr._ZSt3cin:
	.quad	_ZSt3cin
	.section	.rdata$.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_, "dr"
	.p2align	3, 0
	.globl	.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_
	.linkonce	discard
.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_:
	.quad	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_
	.section	.rdata$.refptr._ZSt4cout, "dr"
	.p2align	3, 0
	.globl	.refptr._ZSt4cout
	.linkonce	discard
.refptr._ZSt4cout:
	.quad	_ZSt4cout
