# REQUIRES: system-linux
# RUN: llvm-mc -filetype=obj -triple x86_64-unknown-unknown %s -o %t.o
# RUN: link_fdata %s %t.o %t.fdata
# RUN: llvm-strip --strip-unneeded %t.o
# RUN: %clang %cflags %t.o -o %t.exe -Wl,-q -nostdlib
# RUN: llvm-bolt %t.exe --data %t.fdata -o %t.default --lite=0 -v=2 --cmov-conversion | FileCheck %s --check-prefix=CONVERT
# RUN: llvm-bolt %t.exe --data %t.fdata -o %t.boundary --lite=0 -v=2 --cmov-conversion --cmov-conversion-bias-threshold=50 | FileCheck %s --check-prefix=CONVERT
# RUN: llvm-bolt %t.exe --data %t.fdata -o %t.reject --lite=0 -v=2 --cmov-conversion --cmov-conversion-bias-threshold=51 | FileCheck %s --check-prefix=REJECT
# CONVERT: CMOVConversion: _start, converted static 1/1
# REJECT: CMOVConversion: _start, converted static 0/1

# The conditional block executes on 50% of entries. Both outgoing edges
# have a non-zero misprediction count, above the default 5% threshold.
.text
.globl _start
.type _start,@function
_start:
  .cfi_startproc
# FDATA: 0 [unknown] 0 1 _start 0 0 100
  testq %rdi, %rdi
branch:
  jne join
# FDATA: 1 _start #branch# 1 _start #move# 25 50
# FDATA: 1 _start #branch# 1 _start #join# 25 50
move:
  movq %rsi, %rax
join:
  retq
  .cfi_endproc
.size _start, .-_start
