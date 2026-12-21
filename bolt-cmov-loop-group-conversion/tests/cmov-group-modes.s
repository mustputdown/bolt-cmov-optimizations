# REQUIRES: system-linux
# RUN: llvm-mc -filetype=obj -triple x86_64-unknown-unknown %S/cmov-group-guard.s -o %t.o
# RUN: llvm-strip --strip-unneeded %t.o
# RUN: %clang %cflags %t.o -o %t.exe -Wl,-q -nostdlib
# RUN: not llvm-bolt %t.exe -o %t.a --lite=0 --cmov-group-discover --cmov-conversion 2>&1 | FileCheck %s --check-prefix=OLD --implicit-check-not="Stack dump"
# RUN: not llvm-bolt %t.exe -o %t.b --lite=0 --cmov-group-discover --cmov-group-probe 2>&1 | FileCheck %s --check-prefix=MODE --implicit-check-not="Stack dump"
# RUN: not llvm-bolt %t.exe -o %t.c --lite=0 --cmov-group-function=search_index 2>&1 | FileCheck %s --check-prefix=MODE --implicit-check-not="Stack dump"
# RUN: not llvm-bolt %t.exe -o %t.d --lite=0 --cmov-group-conversion 2>&1 | FileCheck %s --check-prefix=REGION --implicit-check-not="Stack dump"
# RUN: not llvm-bolt %t.exe -o %t.e --lite=0 --cmov-group-conversion --cmov-group-function=search_index --cmov-group-block=16 --cmov-group-first=8 --cmov-group-last=9 2>&1 | FileCheck %s --check-prefix=EVIDENCE --implicit-check-not="Stack dump"
# RUN: not llvm-bolt %t.exe -o %t.f --lite=0 --cmov-group-probe --cmov-group-function=search_index --cmov-group-block=16 --cmov-group-first=8 --cmov-group-last=9 --cmov-group-miss-bound=missing.json 2>&1 | FileCheck %s --check-prefix=PROBE --implicit-check-not="Stack dump"
# OLD: CMOV group modes cannot be combined with --cmov-conversion
# MODE: select exactly one CMOV group mode
# REGION: CMOV group rewriting requires complete region selectors
# EVIDENCE: CMOV group conversion requires measured admission evidence
# PROBE: CMOV group probe cannot consume admission evidence
