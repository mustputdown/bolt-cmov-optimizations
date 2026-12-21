# REQUIRES: system-linux
# RUN: llvm-mc -filetype=obj -triple x86_64-unknown-unknown %s -o %t.o
# RUN: link_fdata %s %t.o %t.fdata
# RUN: llvm-strip --strip-unneeded %t.o
# RUN: %clang %cflags %t.o -o %t.exe -Wl,-q -nostdlib
# RUN: %python %S/Inputs/make-cmov-group-profile.py %t.exe %t.good.json
# RUN: %python %S/Inputs/make-cmov-group-profile.py %t.exe %t.equal.json --misses 100
# RUN: %python %S/Inputs/make-cmov-group-profile.py %t.exe %t.hash.json --bad-hash
# RUN: %python %S/Inputs/make-cmov-group-profile.py %t.exe %t.shape.json --function no_carried
# RUN: llvm-bolt %t.exe --data %t.fdata -o %t.good --lite=0 --cmov-conversion --cmov-group-function=search_index --cmov-group-block=16 --cmov-group-first=8 --cmov-group-last=9 --cmov-group-miss-bound=%t.good.json | FileCheck %s --check-prefix=ACCEPT
# RUN: llvm-bolt %t.exe --data %t.fdata -o %t.equal --lite=0 --cmov-conversion --cmov-group-function=search_index --cmov-group-block=16 --cmov-group-first=8 --cmov-group-last=9 --cmov-group-miss-bound=%t.equal.json | FileCheck %s --check-prefix=EQUAL
# RUN: llvm-bolt %t.exe --data %t.fdata -o %t.hash --lite=0 --cmov-conversion --cmov-group-function=search_index --cmov-group-block=16 --cmov-group-first=8 --cmov-group-last=9 --cmov-group-miss-bound=%t.hash.json | FileCheck %s --check-prefix=HASH
# RUN: llvm-bolt %t.exe --data %t.fdata -o %t.shape --lite=0 --cmov-conversion --cmov-group-function=no_carried --cmov-group-block=16 --cmov-group-first=8 --cmov-group-last=9 --cmov-group-miss-bound=%t.shape.json | FileCheck %s --check-prefix=SHAPE
# ACCEPT: CMOV-GROUP: search_index count=2
# EQUAL: CMOV-GROUP-REJECT: search_index miss-budget
# EQUAL-NOT: CMOV-GROUP:
# HASH: CMOV-GROUP-REJECT: search_index binary-mismatch
# HASH-NOT: CMOV-GROUP:
# SHAPE: CMOV-GROUP-REJECT: no_carried loop-shape
# SHAPE-NOT: CMOV-GROUP:

.text
.globl _start
.type _start,@function
_start:
  retq
.size _start,.-_start

.p2align 4
.globl search_index
.type search_index,@function
search_index:
# FDATA: 0 [unknown] 0 1 search_index 0 0 1000
  mov %rdi,%rax
  test %rsi,%rsi
  jle search_done
  mov %rdi,%rax
.p2align 4
search_loop:
  mov %rax,%rcx
  mov %rsi,%r8
  shr $1,%r8
  mov %r8,%r9
  not %r9
  add %rsi,%r9
  cmp %rdx,(%rax,%r8,8)
  lea 8(%rax,%r8,8),%rax
  cmovae %rcx,%rax
  cmovae %r8,%r9
  mov %r9,%rsi
  test %r9,%r9
search_branch:
  jg search_loop
# FDATA: 1 search_index #search_branch# 1 search_index #search_loop# 0 10000
# FDATA: 1 search_index #search_branch# 1 search_index #search_done# 0 1000
search_done:
  sub %rdi,%rax
  sar $3,%rax
  retq
.size search_index,.-search_index

.p2align 4
.globl no_carried
.type no_carried,@function
no_carried:
# FDATA: 0 [unknown] 0 1 no_carried 0 0 1000
  mov %rdi,%rax
  test %rsi,%rsi
  jle other_done
  mov %rdi,%rax
.p2align 4
other_loop:
  mov %rax,%rcx
  mov %rsi,%r8
  shr $1,%r8
  mov %r8,%r9
  not %r9
  add %rsi,%r9
  # RAX is a comparison value, not an address input.
  cmp %rax,(%rdi,%r8,8)
  lea 8(%rax,%r8,8),%rax
  cmovae %rcx,%rax
  cmovae %r8,%r9
  mov %r9,%rsi
  test %r9,%r9
other_branch:
  jg other_loop
# FDATA: 1 no_carried #other_branch# 1 no_carried #other_loop# 0 10000
# FDATA: 1 no_carried #other_branch# 1 no_carried #other_done# 0 1000
other_done:
  sub %rdi,%rax
  sar $3,%rax
  retq
.size no_carried,.-no_carried
