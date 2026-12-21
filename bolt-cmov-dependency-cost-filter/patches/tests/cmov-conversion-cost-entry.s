# REQUIRES: system-linux
# RUN: llvm-mc -filetype=obj -triple x86_64-unknown-unknown %s -o %t.o
# RUN: link_fdata %s %t.o %t.fdata
# RUN: llvm-strip --strip-unneeded %t.o
# RUN: %clang %cflags %t.o -o %t.exe -Wl,-q -nostdlib -no-pie
# RUN: llvm-bolt %t.exe --data %t.fdata -o %t.cost --lite=0 -v=2 --cmov-conversion --cmov-conversion-cost-model | FileCheck %s
# CHECK: CMOVConversion total: converted static 0/0
# CHECK: CMOV cost totals: accepted=0 profile-rejected=0 unsupported=0 budget-rejected=0
# An external reference to the join makes it an alternate entry. The normal
# pipeline skips this function before the cost filter. Enabling the filter
# must retain that behavior; this is not coverage of its defensive entry check.
.text
.globl _start
.type _start,@function
_start:
 .cfi_startproc
 leaq pointer(%rip),%r10
# FDATA: 0 [unknown] 0 1 _start 0 0 100
 testq %rdi,%rdi
branch:
 je join
# FDATA: 1 _start #branch# 1 _start #move# 25 50
# FDATA: 1 _start #branch# 1 _start #join# 25 50
move:
 movq %rax,%r8
join:
 retq
 .cfi_endproc
.size _start,.-_start
.data
.globl pointer
.type pointer,@object
pointer:
 .quad join
.size pointer,.-pointer
.section .note.GNU-stack,"",@progbits
