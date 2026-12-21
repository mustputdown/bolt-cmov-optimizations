# REQUIRES: system-linux
# RUN: llvm-mc -filetype=obj -triple x86_64-unknown-unknown %s -o %t.o
# RUN: link_fdata %s %t.o %t.fdata
# RUN: llvm-strip --strip-unneeded %t.o
# RUN: %clang %cflags %t.o -o %t.exe -Wl,-q -nostdlib
# RUN: llvm-bolt %t.exe --data %t.fdata -o %t.legacy --lite=0 -v=2 --cmov-conversion | FileCheck %s --check-prefix=LEGACY
# RUN: llvm-bolt %t.exe --data %t.fdata -o %t.cost --lite=0 -v=2 --cmov-conversion --cmov-conversion-cost-model | FileCheck %s --check-prefix=COST
# RUN: llvm-bolt %t.exe --data %t.fdata -o %t.margin --lite=0 -v=2 --cmov-conversion --cmov-conversion-cost-model --cmov-conversion-min-gain=8 | FileCheck %s --check-prefix=MARGIN
# RUN: llvm-bolt %t.exe --data %t.fdata -o %t.high --lite=0 -v=2 --cmov-conversion --cmov-conversion-cost-model --cmov-conversion-mispredict-penalty=64 | FileCheck %s --check-prefix=HIGH
# RUN: llvm-bolt %t.exe --data %t.fdata -o %t.memory --lite=0 -v=2 --cmov-conversion --cmov-conversion-cost-model --cmov-conversion-convert-stack-mem-operand | FileCheck %s --check-prefix=MEMORY
# RUN: llvm-bolt %t.exe --data %t.fdata -o %t.explicit-off --lite=0 -v=2 --cmov-conversion --cmov-conversion-cost-model=false | FileCheck %s --check-prefix=LEGACY
# RUN: llvm-bolt %t.exe -o %t.noprofile --cmov-conversion --cmov-conversion-cost-model | FileCheck %s --check-prefix=NOPROFILE
#
# Full-width register-only candidates are modeled. Equal budget is rejected.
# Repeated destination writes distinguish CMOV's old-destination input from MOV.
# LEGACY: CMOVConversion total: converted static 8/8
# COST: CMOV cost: independent: accept mov-depth=1 cmov-depth=4 added=3.50 budget=4.00
# COST: CMOV cost: chain: budget mov-depth=16 cmov-depth=16 added=8.00 budget=4.00
# COST: CMOV cost: repeated: budget mov-depth=1 cmov-depth=16 added=15.50 budget=4.00
# COST: CMOV cost: short_chain: accept mov-depth=4 cmov-depth=4 added=2.00 budget=4.00
# COST: CMOV cost: boundary: budget mov-depth=8 cmov-depth=8 added=4.00 budget=4.00
# COST: CMOV cost: partial: unsupported
# COST: CMOV cost: narrow: unsupported
# COST: CMOV cost: sparse: profile
# COST: CMOV cost totals: accepted=2 profile-rejected=1 unsupported=2 budget-rejected=3
# NOPROFILE: CMOV cost totals: accepted=0 profile-rejected=0 unsupported=0 budget-rejected=0
# MARGIN: CMOV cost totals: accepted=0 profile-rejected=1 unsupported=2 budget-rejected=5
# HIGH: CMOV cost totals: accepted=5 profile-rejected=1 unsupported=2 budget-rejected=0
# MEMORY: CMOV cost: stack_load: unsupported
# MEMORY: CMOV cost totals: accepted=2 profile-rejected=1 unsupported=3 budget-rejected=3
.text
.globl _start
.type _start,@function
_start:
  retq
.size _start,.-_start

.globl independent
.type independent,@function
independent:
 .cfi_startproc
# FDATA: 0 [unknown] 0 1 independent 0 0 100
 testq %rdi,%rdi
independent_branch:
 je independent_join
# FDATA: 1 independent #independent_branch# 1 independent #independent_move# 12 50
# FDATA: 1 independent #independent_branch# 1 independent #independent_join# 13 50
independent_move:

 movq %rax,%r8
 movq %rax,%r9
 movq %rax,%r10
 movq %rax,%r11
 movq %rax,%r8
 movq %rax,%r9
 movq %rax,%r10
 movq %rax,%r11
 movq %rax,%r8
 movq %rax,%r9
 movq %rax,%r10
 movq %rax,%r11
 movq %rax,%r8
 movq %rax,%r9
 movq %rax,%r10
 movq %rax,%r11
independent_join:
 retq
 .cfi_endproc
.size independent,.-independent

.globl chain
.type chain,@function
chain:
 .cfi_startproc
# FDATA: 0 [unknown] 0 1 chain 0 0 100
 testq %rdi,%rdi
chain_branch:
 je chain_join
# FDATA: 1 chain #chain_branch# 1 chain #chain_move# 12 50
# FDATA: 1 chain #chain_branch# 1 chain #chain_join# 13 50
chain_move:

 movq %rax,%r8
 movq %r8,%r9
 movq %r9,%r10
 movq %r10,%r11
 movq %r11,%r8
 movq %r8,%r9
 movq %r9,%r10
 movq %r10,%r11
 movq %r11,%r8
 movq %r8,%r9
 movq %r9,%r10
 movq %r10,%r11
 movq %r11,%r8
 movq %r8,%r9
 movq %r9,%r10
 movq %r10,%r11
chain_join:
 retq
 .cfi_endproc
.size chain,.-chain

.globl repeated
.type repeated,@function
repeated:
 .cfi_startproc
# FDATA: 0 [unknown] 0 1 repeated 0 0 100
 testq %rdi,%rdi
repeated_branch:
 je repeated_join
# FDATA: 1 repeated #repeated_branch# 1 repeated #repeated_move# 12 50
# FDATA: 1 repeated #repeated_branch# 1 repeated #repeated_join# 13 50
repeated_move:

 movq %rax,%r8
 movq %rax,%r8
 movq %rax,%r8
 movq %rax,%r8
 movq %rax,%r8
 movq %rax,%r8
 movq %rax,%r8
 movq %rax,%r8
 movq %rax,%r8
 movq %rax,%r8
 movq %rax,%r8
 movq %rax,%r8
 movq %rax,%r8
 movq %rax,%r8
 movq %rax,%r8
 movq %rax,%r8
repeated_join:
 retq
 .cfi_endproc
.size repeated,.-repeated

.globl short_chain
.type short_chain,@function
short_chain:
 .cfi_startproc
# FDATA: 0 [unknown] 0 1 short_chain 0 0 100
 testq %rdi,%rdi
short_chain_branch:
 je short_chain_join
# FDATA: 1 short_chain #short_chain_branch# 1 short_chain #short_chain_move# 12 50
# FDATA: 1 short_chain #short_chain_branch# 1 short_chain #short_chain_join# 13 50
short_chain_move:

 movq %rax,%r8
 movq %r8,%r9
 movq %r9,%r10
 movq %r10,%r11
short_chain_join:
 retq
 .cfi_endproc
.size short_chain,.-short_chain

.globl boundary
.type boundary,@function
boundary:
 .cfi_startproc
# FDATA: 0 [unknown] 0 1 boundary 0 0 100
 testq %rdi,%rdi
boundary_branch:
 je boundary_join
# FDATA: 1 boundary #boundary_branch# 1 boundary #boundary_move# 12 50
# FDATA: 1 boundary #boundary_branch# 1 boundary #boundary_join# 13 50
boundary_move:

 movq %rax,%r8
 movq %r8,%r9
 movq %r9,%r10
 movq %r10,%r11
 movq %r11,%r8
 movq %r8,%r9
 movq %r9,%r10
 movq %r10,%r11
boundary_join:
 retq
 .cfi_endproc
.size boundary,.-boundary

.globl partial
.type partial,@function
partial:
 .cfi_startproc
# FDATA: 0 [unknown] 0 1 partial 0 0 100
 testq %rdi,%rdi
partial_branch:
 je partial_join
# FDATA: 1 partial #partial_branch# 1 partial #partial_move# 12 50
# FDATA: 1 partial #partial_branch# 1 partial #partial_join# 13 50
partial_move:

 movl %eax,%r8d
partial_join:
 retq
 .cfi_endproc
.size partial,.-partial

.globl narrow
.type narrow,@function
narrow:
 .cfi_startproc
# FDATA: 0 [unknown] 0 1 narrow 0 0 100
 testq %rdi,%rdi
narrow_branch:
 je narrow_join
# FDATA: 1 narrow #narrow_branch# 1 narrow #narrow_move# 12 50
# FDATA: 1 narrow #narrow_branch# 1 narrow #narrow_join# 13 50
narrow_move:

 movw %ax,%r8w
narrow_join:
 retq
 .cfi_endproc
.size narrow,.-narrow

.globl sparse
.type sparse,@function
sparse:
 .cfi_startproc
# FDATA: 0 [unknown] 0 1 sparse 0 0 20
 testq %rdi,%rdi
sparse_branch:
 je sparse_join
# FDATA: 1 sparse #sparse_branch# 1 sparse #sparse_move# 2 10
# FDATA: 1 sparse #sparse_branch# 1 sparse #sparse_join# 3 10
sparse_move:

 movq %rax,%r8
sparse_join:
 retq
 .cfi_endproc
.size sparse,.-sparse

.globl stack_load
.type stack_load,@function
stack_load:
 .cfi_startproc
# FDATA: 0 [unknown] 0 1 stack_load 0 0 100
 testq %rdi,%rdi
stack_load_branch:
 je stack_load_join
# FDATA: 1 stack_load #stack_load_branch# 1 stack_load #stack_load_move# 12 50
# FDATA: 1 stack_load #stack_load_branch# 1 stack_load #stack_load_join# 13 50
stack_load_move:

 movq (%rsp),%r8
stack_load_join:
 retq
 .cfi_endproc
.size stack_load,.-stack_load

.section .note.GNU-stack,"",@progbits
