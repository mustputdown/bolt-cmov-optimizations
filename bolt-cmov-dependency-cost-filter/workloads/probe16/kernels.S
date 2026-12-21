.text
.p2align 6
.globl independent_branch
.type independent_branch,@function
independent_branch:
.cfi_startproc
mov $1,%rax
mov $1,%r8
mov $1,%r9
mov $1,%r10
mov $1,%r11
test %rsi,%rsi
jz 3f
.p2align 5
1:
testb $1,(%rdi)
jz 2f
mov %rax,%r8
mov %rax,%r9
mov %rax,%r10
mov %rax,%r11
mov %rax,%r8
mov %rax,%r9
mov %rax,%r10
mov %rax,%r11
mov %rax,%r8
mov %rax,%r9
mov %rax,%r10
mov %rax,%r11
mov %rax,%r8
mov %rax,%r9
mov %rax,%r10
mov %rax,%r11
2:
add %r11,%rax
rol $7,%rax
add $1,%rax
inc %rdi
dec %rsi
jnz 1b
3:
ret
.cfi_endproc
.size independent_branch,.-independent_branch
.p2align 6
.globl independent_cmov
.type independent_cmov,@function
independent_cmov:
.cfi_startproc
mov $1,%rax
mov $1,%r8
mov $1,%r9
mov $1,%r10
mov $1,%r11
test %rsi,%rsi
jz 3f
.p2align 5
1:
testb $1,(%rdi)
cmovnz %rax,%r8
cmovnz %rax,%r9
cmovnz %rax,%r10
cmovnz %rax,%r11
cmovnz %rax,%r8
cmovnz %rax,%r9
cmovnz %rax,%r10
cmovnz %rax,%r11
cmovnz %rax,%r8
cmovnz %rax,%r9
cmovnz %rax,%r10
cmovnz %rax,%r11
cmovnz %rax,%r8
cmovnz %rax,%r9
cmovnz %rax,%r10
cmovnz %rax,%r11
2:
add %r11,%rax
rol $7,%rax
add $1,%rax
inc %rdi
dec %rsi
jnz 1b
3:
ret
.cfi_endproc
.size independent_cmov,.-independent_cmov
.p2align 6
.globl chain_branch
.type chain_branch,@function
chain_branch:
.cfi_startproc
mov $1,%rax
mov $1,%r8
mov $1,%r9
mov $1,%r10
mov $1,%r11
test %rsi,%rsi
jz 3f
.p2align 5
1:
testb $1,(%rdi)
jz 2f
mov %rax,%r8
mov %r8,%r9
mov %r9,%r10
mov %r10,%r11
mov %r11,%r8
mov %r8,%r9
mov %r9,%r10
mov %r10,%r11
mov %r11,%r8
mov %r8,%r9
mov %r9,%r10
mov %r10,%r11
mov %r11,%r8
mov %r8,%r9
mov %r9,%r10
mov %r10,%r11
2:
add %r11,%rax
rol $7,%rax
add $1,%rax
inc %rdi
dec %rsi
jnz 1b
3:
ret
.cfi_endproc
.size chain_branch,.-chain_branch
.p2align 6
.globl chain_cmov
.type chain_cmov,@function
chain_cmov:
.cfi_startproc
mov $1,%rax
mov $1,%r8
mov $1,%r9
mov $1,%r10
mov $1,%r11
test %rsi,%rsi
jz 3f
.p2align 5
1:
testb $1,(%rdi)
cmovnz %rax,%r8
cmovnz %r8,%r9
cmovnz %r9,%r10
cmovnz %r10,%r11
cmovnz %r11,%r8
cmovnz %r8,%r9
cmovnz %r9,%r10
cmovnz %r10,%r11
cmovnz %r11,%r8
cmovnz %r8,%r9
cmovnz %r9,%r10
cmovnz %r10,%r11
cmovnz %r11,%r8
cmovnz %r8,%r9
cmovnz %r9,%r10
cmovnz %r10,%r11
2:
add %r11,%rax
rol $7,%rax
add $1,%rax
inc %rdi
dec %rsi
jnz 1b
3:
ret
.cfi_endproc
.size chain_cmov,.-chain_cmov
.section .note.GNU-stack,"",@progbits
