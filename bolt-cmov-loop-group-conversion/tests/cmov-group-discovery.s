# REQUIRES: system-linux
# RUN: llvm-mc -filetype=obj -triple x86_64-unknown-unknown %S/cmov-group-guard.s -o %t.o
# RUN: llvm-strip --strip-unneeded %t.o
# RUN: %clang %cflags %t.o -o %t.exe -Wl,-q -nostdlib
# RUN: llvm-bolt %t.exe -o %t.scan --lite=0 --cmov-conversion --cmov-group-discover | FileCheck %s --check-prefix=DISCOVER --implicit-check-not=CMOV-GROUP:
# RUN: not llvm-bolt %t.exe -o %t.conflict --lite=0 --cmov-conversion --cmov-group-discover --cmov-group-function=search_index 2>&1 | FileCheck %s --check-prefix=CONFLICT --implicit-check-not="Stack dump"
# DISCOVER: CMOV-GROUP-CANDIDATE: {{.*}}"block":16{{.*}}"first":8{{.*}}"function":"search_index"{{.*}}"last":9{{.*}}"loop_branch":57{{.*}}"loop_branch_offset_known":true{{.*}}"loop_exit":59
# DISCOVER-NOT: CMOV-GROUP-CANDIDATE:
# CONFLICT: CMOV discovery cannot be combined with rewrite selectors
