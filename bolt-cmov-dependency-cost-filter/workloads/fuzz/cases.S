.text
.globl case000
.type case000,@function
case000:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case000_branch:
jz case000_join
case000_move:
mov %rsi,%rax
mov %r8,%r11
mov %r9,%rax
mov %r8,%rax
mov %rdx,%r8
mov %rax,%r11
mov %r9,%r8
mov %rsi,%rax
mov %rax,%rsi
mov %rsi,%r11
mov %rax,%rdx
mov %r9,%r10
mov %rax,%rax
mov %rdx,%r9
mov %rsi,%rsi
mov %r8,%rcx
mov %r10,%r11
mov %rsi,%r8
mov %rax,%rsi
mov %r9,%rax
mov %rcx,%rcx
mov %r11,%rdx
mov %r10,%r10
mov %rax,%r11
mov %r8,%rcx
mov %rsi,%rdx
mov %r11,%r11
mov %r10,%rsi
mov %r10,%r11
mov %rdx,%r11
mov %rax,%r9
case000_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case000,.-case000
.globl case001
.type case001,@function
case001:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case001_branch:
jz case001_join
case001_move:
mov %r11,%rdx
mov %r11,%rdx
mov %r8,%rax
mov %r10,%r11
mov %r10,%r8
case001_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case001,.-case001
.globl case002
.type case002,@function
case002:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case002_branch:
jz case002_join
case002_move:
mov %r11,%r11
mov %r8,%r9
mov %r9,%r10
mov %rsi,%rsi
mov %r10,%r9
mov %r9,%rax
mov %rax,%r11
mov %r8,%r8
mov %r8,%rax
mov %rax,%rdx
mov %r11,%rdx
mov %rcx,%r10
mov %rax,%rdx
mov %r11,%r9
mov %r10,%rax
mov %rsi,%rcx
mov %rcx,%r11
mov %rcx,%r11
mov %rdx,%r10
mov %r10,%r9
mov %rcx,%rsi
mov %r11,%rax
mov %rcx,%rdx
mov %rcx,%r9
mov %r11,%r10
mov %rax,%rax
mov %r11,%rsi
mov %rax,%r10
mov %rsi,%rax
case002_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case002,.-case002
.globl case003
.type case003,@function
case003:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case003_branch:
jz case003_join
case003_move:
mov %rax,%r8
mov %rax,%rax
mov %r11,%r9
mov %r8,%rax
mov %r9,%r9
mov %r10,%r10
mov %r11,%rdx
mov %rsi,%rsi
mov %r11,%r10
mov %rsi,%r11
mov %rax,%rsi
mov %r8,%rdx
mov %r8,%rsi
mov %rsi,%r11
mov %rsi,%r11
mov %rsi,%r9
mov %r8,%r10
mov %rdx,%rcx
mov %r11,%rax
mov %rsi,%r11
mov %r11,%rdx
mov %rdx,%r9
mov %rsi,%rsi
mov %rcx,%r8
mov %r8,%rax
mov %r11,%r11
mov %r11,%rdx
mov %rax,%r8
mov %r10,%rsi
mov %r10,%r11
mov %rax,%r11
mov %r8,%r9
case003_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case003,.-case003
.globl case004
.type case004,@function
case004:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case004_branch:
jz case004_join
case004_move:
mov %rdx,%rax
mov %rdx,%r11
mov %r9,%r11
mov %r10,%r9
mov %r11,%rax
case004_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case004,.-case004
.globl case005
.type case005,@function
case005:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case005_branch:
jz case005_join
case005_move:
mov %r9,%rdx
mov %r11,%r8
mov %rdx,%r11
mov %r11,%rsi
mov %rdx,%rdx
mov %rdx,%rdx
mov %r10,%r10
mov %rsi,%rcx
mov %r9,%r9
mov %r11,%r9
mov %r8,%rsi
mov %r9,%r9
case005_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case005,.-case005
.globl case006
.type case006,@function
case006:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case006_branch:
jz case006_join
case006_move:
mov %r10,%rdx
mov %rax,%rsi
mov %rcx,%r10
mov %rcx,%rcx
mov %r9,%r9
mov %rdx,%r10
mov %rsi,%rdx
mov %r9,%r11
mov %r10,%rdx
mov %r11,%r9
mov %rax,%r10
mov %r8,%rax
mov %r11,%rsi
mov %rdx,%rsi
mov %r9,%r11
mov %rdx,%rax
mov %r9,%rdx
mov %rax,%r8
mov %rdx,%r8
mov %rdx,%r9
mov %r8,%rsi
mov %r9,%r8
mov %rcx,%r11
mov %rsi,%r11
mov %rax,%rcx
mov %r10,%rcx
mov %r8,%r11
mov %rdx,%r8
mov %r10,%r8
mov %rsi,%r11
mov %r9,%r11
mov %r8,%r8
case006_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case006,.-case006
.globl case007
.type case007,@function
case007:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case007_branch:
jz case007_join
case007_move:
mov %r11,%r11
mov %rcx,%rcx
mov %rcx,%rdx
mov %rcx,%r10
mov %rcx,%r10
mov %rsi,%rcx
mov %r8,%r10
mov %r8,%rax
mov %rax,%r10
mov %r9,%r10
mov %rdx,%rsi
mov %rcx,%rdx
mov %rax,%rdx
mov %rsi,%rcx
mov %r9,%rax
mov %r8,%r11
mov %rax,%rsi
mov %rsi,%r10
mov %r10,%r8
mov %r11,%r8
mov %r11,%r10
mov %r10,%r8
mov %r10,%rsi
mov %rdx,%r9
case007_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case007,.-case007
.globl case008
.type case008,@function
case008:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case008_branch:
jz case008_join
case008_move:
mov %rsi,%r8
mov %r9,%rdx
mov %r10,%rdx
mov %rdx,%rsi
mov %r10,%r10
mov %r9,%r10
mov %r8,%rsi
mov %rsi,%r9
mov %rsi,%r11
mov %rax,%r9
mov %rdx,%r11
mov %r10,%r11
mov %rax,%rdx
mov %rdx,%rsi
mov %r9,%r10
mov %rsi,%rsi
mov %rdx,%rdx
mov %r8,%r8
mov %r9,%r10
mov %r9,%rdx
mov %rsi,%r9
mov %rsi,%r9
mov %r11,%r9
mov %r11,%rsi
mov %rcx,%rdx
mov %rsi,%r11
mov %r9,%r9
mov %rsi,%rdx
mov %rsi,%r8
mov %r11,%rcx
mov %r10,%r10
mov %r11,%rdx
case008_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case008,.-case008
.globl case009
.type case009,@function
case009:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case009_branch:
jz case009_join
case009_move:
mov %r9,%rcx
mov %r10,%rax
mov %rax,%r8
mov %r9,%rax
mov %rdx,%r10
mov %rax,%r11
mov %rax,%rdx
case009_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case009,.-case009
.globl case010
.type case010,@function
case010:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case010_branch:
jz case010_join
case010_move:
mov %rax,%rax
mov %r11,%rcx
mov %r8,%r10
case010_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case010,.-case010
.globl case011
.type case011,@function
case011:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case011_branch:
jz case011_join
case011_move:
mov %r9,%r10
mov %r10,%r8
case011_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case011,.-case011
.globl case012
.type case012,@function
case012:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case012_branch:
jz case012_join
case012_move:
mov %r10,%rdx
mov %r9,%rax
mov %rax,%rax
mov %r8,%rax
mov %rdx,%rax
mov %r9,%rsi
mov %rcx,%r11
mov %rcx,%rcx
mov %rax,%rax
case012_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case012,.-case012
.globl case013
.type case013,@function
case013:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case013_branch:
jz case013_join
case013_move:
mov %rsi,%r8
mov %r11,%rcx
mov %rcx,%r8
mov %r10,%rax
case013_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case013,.-case013
.globl case014
.type case014,@function
case014:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case014_branch:
jz case014_join
case014_move:
mov %r10,%rax
mov %rdx,%r9
mov %r11,%r8
mov %r11,%r9
mov %rsi,%rdx
mov %rcx,%r8
mov %rax,%r11
case014_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case014,.-case014
.globl case015
.type case015,@function
case015:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case015_branch:
jz case015_join
case015_move:
mov %r11,%r10
mov %r9,%rcx
mov %r9,%rax
mov %rax,%r10
mov %rdx,%r9
mov %rsi,%r10
case015_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case015,.-case015
.globl case016
.type case016,@function
case016:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case016_branch:
jz case016_join
case016_move:
mov %r10,%r8
mov %rdx,%r10
mov %rdx,%r10
mov %rax,%rcx
mov %rcx,%r11
mov %r11,%r11
mov %rcx,%r10
mov %r8,%r11
mov %rcx,%rcx
mov %rax,%r10
mov %r10,%r11
mov %rcx,%r9
mov %r10,%rcx
mov %rdx,%rcx
mov %r9,%rcx
mov %r11,%r10
mov %r11,%rsi
mov %r10,%r8
mov %r9,%rdx
mov %r9,%r9
mov %r10,%rsi
mov %rsi,%rsi
mov %r8,%rax
mov %r8,%rdx
mov %r8,%rcx
mov %r9,%r10
mov %r11,%rsi
mov %rdx,%r11
mov %r10,%r8
mov %r9,%rsi
case016_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case016,.-case016
.globl case017
.type case017,@function
case017:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case017_branch:
jz case017_join
case017_move:
mov %r8,%r8
mov %rsi,%r8
mov %r9,%rax
mov %r11,%r9
mov %r9,%r9
mov %r11,%r11
mov %rsi,%rcx
mov %r11,%r8
mov %rax,%r9
mov %rcx,%r10
mov %r8,%rdx
mov %rsi,%rcx
mov %rdx,%r8
mov %rax,%rcx
mov %r9,%rcx
mov %r10,%r8
mov %rax,%rdx
mov %r11,%rcx
mov %r11,%r8
mov %rax,%r10
mov %rcx,%r8
mov %r9,%rdx
case017_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case017,.-case017
.globl case018
.type case018,@function
case018:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case018_branch:
jz case018_join
case018_move:
mov %r9,%rcx
mov %rdx,%rsi
mov %r11,%r11
mov %r8,%rsi
mov %r9,%rsi
mov %rdx,%rcx
mov %rdx,%r11
mov %r10,%r11
mov %rsi,%r11
mov %rcx,%r9
mov %rsi,%r10
mov %rdx,%r8
mov %rdx,%r9
mov %r8,%r8
mov %rax,%rsi
mov %r10,%rcx
mov %rdx,%r8
mov %r8,%rcx
mov %rax,%rdx
mov %rcx,%rax
mov %r11,%r11
mov %r9,%rdx
mov %rsi,%r11
mov %r8,%rax
case018_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case018,.-case018
.globl case019
.type case019,@function
case019:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case019_branch:
jz case019_join
case019_move:
mov %rax,%r11
mov %rsi,%rax
mov %rsi,%r10
mov %rdx,%rcx
mov %r11,%rsi
mov %r10,%rcx
case019_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case019,.-case019
.globl case020
.type case020,@function
case020:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case020_branch:
jz case020_join
case020_move:
mov %r8,%r11
mov %rax,%r11
mov %rax,%rsi
mov %rsi,%rsi
mov %r9,%r10
mov %rax,%r11
mov %r10,%rax
case020_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case020,.-case020
.globl case021
.type case021,@function
case021:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case021_branch:
jz case021_join
case021_move:
mov %r9,%r9
mov %rsi,%r10
mov %rcx,%r9
mov %rcx,%rcx
mov %r8,%rdx
mov %rax,%rax
mov %rax,%rcx
mov %r11,%r11
mov %r9,%r9
mov %r10,%r9
mov %r9,%rcx
mov %r8,%rcx
mov %rdx,%rdx
mov %r8,%rax
mov %rax,%r11
mov %rdx,%rdx
mov %r8,%rax
mov %rax,%r11
mov %r8,%rcx
mov %r9,%rcx
mov %r8,%rsi
mov %r11,%r9
mov %rdx,%r10
mov %r10,%rdx
mov %rax,%rsi
mov %r10,%r10
mov %r10,%rsi
mov %r8,%r11
mov %rsi,%rsi
mov %rdx,%r10
mov %rdx,%r8
mov %rsi,%rdx
case021_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case021,.-case021
.globl case022
.type case022,@function
case022:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case022_branch:
jz case022_join
case022_move:
mov %rcx,%r9
mov %r10,%r11
mov %rdx,%rdx
mov %rcx,%r9
mov %r9,%rcx
mov %rdx,%r9
mov %rcx,%rdx
mov %rsi,%rsi
mov %r9,%r10
mov %rsi,%r9
mov %r10,%rsi
case022_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case022,.-case022
.globl case023
.type case023,@function
case023:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case023_branch:
jz case023_join
case023_move:
mov %r9,%rdx
mov %r11,%r11
mov %rsi,%rax
mov %rcx,%r10
mov %rsi,%rcx
mov %rdx,%r10
mov %rax,%rdx
mov %rcx,%rax
mov %r9,%rcx
mov %rcx,%r8
mov %r8,%r10
mov %r8,%r10
mov %r8,%rdx
mov %r10,%r8
mov %rcx,%rax
mov %r11,%rax
mov %rax,%r8
mov %r8,%rax
mov %r11,%rax
mov %rcx,%r10
mov %r10,%r10
mov %rax,%r8
mov %rdx,%rax
case023_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case023,.-case023
.globl case024
.type case024,@function
case024:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case024_branch:
jz case024_join
case024_move:
mov %rdx,%r8
mov %rsi,%rdx
mov %rdx,%rdx
mov %rsi,%rcx
mov %r8,%r9
mov %rdx,%r10
mov %rdx,%r8
mov %r8,%r11
mov %r11,%r11
mov %rax,%r10
mov %rax,%rax
mov %rax,%r9
mov %rdx,%rdx
mov %r9,%rcx
mov %rsi,%rax
mov %rcx,%rax
mov %rsi,%rax
mov %rax,%r9
mov %rax,%r9
mov %rax,%r9
mov %r9,%rax
mov %r10,%rax
mov %rcx,%r9
mov %rdx,%rcx
mov %rsi,%r11
mov %r11,%rdx
mov %r10,%r11
mov %r8,%r11
case024_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case024,.-case024
.globl case025
.type case025,@function
case025:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case025_branch:
jz case025_join
case025_move:
mov %rax,%r11
case025_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case025,.-case025
.globl case026
.type case026,@function
case026:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case026_branch:
jz case026_join
case026_move:
mov %r10,%rax
mov %rsi,%r11
mov %rsi,%rcx
mov %r10,%r8
mov %r10,%rcx
mov %r9,%r8
mov %rcx,%r9
case026_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case026,.-case026
.globl case027
.type case027,@function
case027:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case027_branch:
jz case027_join
case027_move:
mov %r9,%r11
case027_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case027,.-case027
.globl case028
.type case028,@function
case028:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case028_branch:
jz case028_join
case028_move:
mov %r11,%rcx
mov %rcx,%r9
mov %r11,%r9
mov %r8,%r10
mov %r11,%rcx
mov %r11,%rdx
mov %rax,%rcx
mov %r11,%r11
mov %rdx,%r10
mov %rdx,%rdx
mov %rcx,%rdx
mov %rax,%r10
mov %rdx,%r10
mov %rsi,%r9
mov %r9,%r10
mov %r10,%rsi
mov %r9,%rdx
case028_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case028,.-case028
.globl case029
.type case029,@function
case029:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case029_branch:
jz case029_join
case029_move:
mov %r8,%r10
mov %rsi,%r8
mov %r11,%rdx
mov %rcx,%rsi
mov %rax,%rcx
mov %rcx,%r9
mov %rax,%rcx
mov %rax,%r9
mov %r8,%rcx
mov %r10,%rax
mov %rsi,%rdx
case029_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case029,.-case029
.globl case030
.type case030,@function
case030:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case030_branch:
jz case030_join
case030_move:
mov %rsi,%r10
mov %rsi,%r11
mov %rdx,%r11
mov %r11,%rdx
mov %r8,%rdx
mov %rsi,%r8
mov %rax,%r8
mov %r11,%rcx
case030_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case030,.-case030
.globl case031
.type case031,@function
case031:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case031_branch:
jz case031_join
case031_move:
mov %r10,%r10
mov %rsi,%rax
mov %r8,%r9
mov %rsi,%rdx
mov %r10,%r10
mov %r11,%r9
mov %rsi,%rdx
mov %rax,%r9
mov %rdx,%rsi
mov %r10,%r10
mov %r11,%r8
mov %r9,%rcx
mov %rdx,%rdx
mov %r11,%rax
mov %rax,%rax
mov %r10,%rsi
mov %r11,%r10
mov %rsi,%rax
mov %rax,%rcx
mov %rsi,%rax
mov %rsi,%r10
case031_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case031,.-case031
.globl case032
.type case032,@function
case032:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case032_branch:
jz case032_join
case032_move:
mov %r8,%r9
mov %rsi,%rdx
mov %r8,%rax
mov %rax,%rdx
mov %rdx,%rsi
mov %r10,%rax
mov %rsi,%r8
mov %r10,%r11
mov %rcx,%rcx
mov %rsi,%r10
mov %r9,%r11
mov %rsi,%rsi
mov %r10,%rcx
mov %rcx,%rdx
case032_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case032,.-case032
.globl case033
.type case033,@function
case033:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case033_branch:
jz case033_join
case033_move:
mov %r11,%r11
mov %r11,%rdx
mov %rdx,%rax
case033_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case033,.-case033
.globl case034
.type case034,@function
case034:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case034_branch:
jz case034_join
case034_move:
mov %r9,%rdx
mov %r10,%rdx
mov %r11,%rsi
mov %r8,%r10
mov %rax,%r8
mov %rsi,%r9
mov %rax,%rax
mov %rcx,%r10
mov %rdx,%r11
mov %r8,%rcx
mov %rcx,%rax
mov %rsi,%rax
mov %rax,%r11
mov %rsi,%r8
mov %rdx,%rcx
mov %rdx,%rax
mov %r9,%r10
mov %rdx,%rcx
case034_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case034,.-case034
.globl case035
.type case035,@function
case035:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case035_branch:
jz case035_join
case035_move:
mov %rsi,%rcx
mov %rax,%rax
mov %r11,%rax
mov %r11,%r11
mov %r8,%r8
mov %rax,%rcx
mov %rax,%rcx
mov %rdx,%r11
mov %r10,%rdx
mov %rcx,%r9
mov %r9,%r8
mov %r9,%rsi
mov %rsi,%rdx
mov %r9,%r9
mov %rdx,%r8
mov %r10,%rcx
mov %r11,%rcx
mov %rsi,%r8
mov %r9,%rdx
mov %rdx,%rsi
mov %r9,%r11
mov %rcx,%r10
mov %rax,%rax
mov %rcx,%r10
mov %r8,%rdx
case035_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case035,.-case035
.globl case036
.type case036,@function
case036:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case036_branch:
jz case036_join
case036_move:
mov %r10,%r8
mov %rax,%rdx
mov %r10,%r8
mov %rcx,%rcx
mov %r9,%rdx
mov %r8,%rdx
mov %r11,%rax
mov %r9,%r10
mov %r8,%r9
mov %r9,%rcx
mov %r8,%rax
mov %r10,%r8
mov %rdx,%rsi
mov %r8,%rdx
mov %r10,%r9
mov %r10,%rdx
mov %rax,%r11
mov %rcx,%rdx
mov %rax,%r10
mov %r10,%rsi
mov %rcx,%r10
mov %rax,%r11
mov %rcx,%rcx
mov %r10,%rcx
mov %r10,%r11
mov %r10,%rcx
mov %r9,%r8
mov %rcx,%rcx
mov %r11,%rax
case036_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case036,.-case036
.globl case037
.type case037,@function
case037:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case037_branch:
jz case037_join
case037_move:
mov %r10,%r9
mov %r11,%rcx
case037_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case037,.-case037
.globl case038
.type case038,@function
case038:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case038_branch:
jz case038_join
case038_move:
mov %r9,%rax
case038_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case038,.-case038
.globl case039
.type case039,@function
case039:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case039_branch:
jz case039_join
case039_move:
mov %r8,%r11
mov %r9,%rax
mov %r11,%r11
mov %r8,%rdx
mov %r8,%r11
mov %rax,%r9
mov %rax,%r9
mov %r10,%rdx
mov %r9,%rdx
mov %rsi,%r11
mov %rsi,%r9
mov %r10,%rcx
mov %r10,%rsi
mov %rsi,%rdx
mov %r8,%r11
mov %rdx,%rcx
mov %r9,%rdx
mov %r11,%r9
mov %r10,%r10
mov %r8,%rcx
mov %r10,%rdx
mov %rax,%r11
mov %rdx,%rsi
mov %r8,%r10
mov %rcx,%r10
mov %r11,%rax
mov %r9,%rcx
mov %rcx,%r11
case039_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case039,.-case039
.globl case040
.type case040,@function
case040:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case040_branch:
jz case040_join
case040_move:
mov %r9,%rdx
mov %rax,%rax
mov %rcx,%r8
mov %rdx,%r8
mov %rsi,%r11
mov %rsi,%rdx
mov %r8,%rax
mov %r10,%rax
mov %r8,%r11
mov %rax,%rax
mov %r11,%r10
mov %rcx,%r9
mov %r11,%r9
mov %rax,%rax
mov %rsi,%r10
mov %r8,%r10
mov %r9,%r11
mov %r8,%r8
mov %r8,%rsi
mov %rdx,%r10
mov %r9,%r11
mov %rax,%rax
case040_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case040,.-case040
.globl case041
.type case041,@function
case041:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case041_branch:
jz case041_join
case041_move:
mov %r11,%rcx
mov %rax,%r11
mov %r9,%r9
mov %r8,%rsi
mov %rax,%rcx
mov %rsi,%r8
mov %rax,%r11
mov %rcx,%rsi
mov %r10,%rcx
mov %r9,%r11
mov %rax,%rax
mov %r9,%rcx
mov %r11,%rcx
mov %r10,%rcx
mov %r10,%rdx
mov %r11,%rax
mov %rsi,%r10
case041_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case041,.-case041
.globl case042
.type case042,@function
case042:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case042_branch:
jz case042_join
case042_move:
mov %r11,%rax
mov %r10,%rsi
mov %rdx,%r11
mov %r8,%r11
mov %r9,%rax
mov %rax,%r10
mov %rax,%rax
mov %r10,%rdx
mov %r11,%rsi
mov %r10,%r9
mov %rax,%r11
mov %r9,%rsi
mov %r11,%rcx
mov %r8,%rax
mov %rdx,%rax
mov %rcx,%rsi
case042_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case042,.-case042
.globl case043
.type case043,@function
case043:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case043_branch:
jz case043_join
case043_move:
mov %rax,%r8
mov %rax,%rax
mov %rsi,%rcx
mov %rcx,%rcx
mov %rsi,%r8
mov %r10,%rcx
mov %rdx,%r8
mov %rsi,%rcx
mov %r9,%r9
mov %r8,%r10
mov %r11,%rcx
mov %rcx,%r8
mov %r8,%rax
mov %rax,%rcx
mov %r8,%r9
mov %rax,%rdx
case043_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case043,.-case043
.globl case044
.type case044,@function
case044:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case044_branch:
jz case044_join
case044_move:
mov %r10,%r11
mov %r10,%rax
mov %rcx,%r11
mov %r11,%rsi
mov %r11,%rcx
mov %rcx,%rcx
mov %rcx,%rsi
mov %r9,%r9
mov %rdx,%r11
mov %r9,%rsi
case044_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case044,.-case044
.globl case045
.type case045,@function
case045:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case045_branch:
jz case045_join
case045_move:
mov %r11,%rsi
mov %r10,%r9
mov %rdx,%r9
mov %rax,%r9
mov %r11,%rsi
mov %r11,%r11
mov %r11,%rsi
mov %rsi,%rcx
mov %r11,%rsi
case045_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case045,.-case045
.globl case046
.type case046,@function
case046:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case046_branch:
jz case046_join
case046_move:
mov %rsi,%rsi
mov %rsi,%rcx
mov %rax,%rsi
mov %rdx,%rsi
mov %r9,%rsi
mov %rcx,%rdx
mov %rdx,%r11
mov %r8,%r8
mov %r9,%r10
mov %r11,%r8
mov %r9,%rdx
mov %r10,%r11
mov %rsi,%rsi
mov %r9,%r11
mov %rax,%r9
mov %r10,%rsi
mov %rax,%rdx
mov %r10,%r11
mov %r9,%rax
mov %r8,%r9
mov %rax,%rsi
mov %r10,%r8
mov %r10,%rsi
case046_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case046,.-case046
.globl case047
.type case047,@function
case047:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case047_branch:
jz case047_join
case047_move:
mov %r8,%r11
mov %rax,%r11
mov %r9,%rcx
mov %r10,%r9
mov %r11,%r11
mov %r9,%r9
mov %rax,%rax
mov %rcx,%r11
case047_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case047,.-case047
.globl case048
.type case048,@function
case048:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case048_branch:
jz case048_join
case048_move:
mov %rax,%rcx
mov %rsi,%rcx
mov %rsi,%r10
mov %rax,%r10
mov %r11,%rdx
mov %rcx,%r8
mov %r8,%r9
mov %r8,%r8
mov %rsi,%rcx
mov %rax,%r10
mov %r9,%rdx
mov %rcx,%r8
mov %r9,%r8
mov %r10,%r10
mov %rdx,%r8
mov %r10,%rcx
mov %r8,%r9
mov %rcx,%rdx
mov %rax,%rsi
mov %r10,%r11
mov %r11,%rsi
mov %rax,%r9
mov %r11,%r9
mov %rcx,%r11
mov %r10,%rcx
mov %rcx,%r11
mov %r9,%r9
case048_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case048,.-case048
.globl case049
.type case049,@function
case049:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case049_branch:
jz case049_join
case049_move:
mov %rax,%r8
mov %r8,%rax
mov %rdx,%rcx
mov %rdx,%r9
mov %rsi,%r11
mov %r8,%rdx
mov %r8,%r9
case049_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case049,.-case049
.globl case050
.type case050,@function
case050:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case050_branch:
jz case050_join
case050_move:
mov %r8,%r11
mov %rcx,%r9
mov %rsi,%rdx
mov %rcx,%rsi
mov %rax,%rsi
mov %rcx,%r8
mov %rax,%r9
mov %rdx,%r11
mov %rdx,%r11
mov %r8,%rax
case050_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case050,.-case050
.globl case051
.type case051,@function
case051:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case051_branch:
jz case051_join
case051_move:
mov %rdx,%rax
mov %r9,%rdx
case051_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case051,.-case051
.globl case052
.type case052,@function
case052:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case052_branch:
jz case052_join
case052_move:
mov %r11,%r8
mov %r8,%rdx
case052_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case052,.-case052
.globl case053
.type case053,@function
case053:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case053_branch:
jz case053_join
case053_move:
mov %rcx,%rax
case053_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case053,.-case053
.globl case054
.type case054,@function
case054:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case054_branch:
jz case054_join
case054_move:
mov %rax,%rdx
mov %r8,%r11
mov %r9,%rax
mov %r10,%rcx
mov %rdx,%r8
mov %r8,%r10
mov %r9,%rax
mov %r11,%rdx
mov %r8,%rcx
mov %rax,%rcx
mov %rsi,%r9
mov %r8,%r10
mov %r9,%r8
mov %rcx,%rax
mov %rsi,%r8
mov %r10,%r9
mov %r9,%rdx
mov %rdx,%rcx
mov %r10,%rsi
mov %rax,%rcx
case054_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case054,.-case054
.globl case055
.type case055,@function
case055:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case055_branch:
jz case055_join
case055_move:
mov %r10,%rsi
mov %rsi,%rax
mov %r9,%rdx
mov %rcx,%r11
mov %r8,%rcx
mov %rax,%rsi
mov %r10,%rcx
mov %rax,%r9
mov %r9,%r8
mov %rsi,%r11
mov %rsi,%rdx
mov %r9,%rcx
mov %rdx,%rsi
mov %rdx,%rcx
mov %r11,%rax
mov %r11,%r11
case055_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case055,.-case055
.globl case056
.type case056,@function
case056:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case056_branch:
jz case056_join
case056_move:
mov %rsi,%rdx
case056_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case056,.-case056
.globl case057
.type case057,@function
case057:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case057_branch:
jz case057_join
case057_move:
mov %r11,%rdx
mov %r9,%rdx
mov %r10,%rcx
mov %r11,%rsi
mov %rdx,%rdx
mov %rax,%r8
mov %r10,%r8
case057_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case057,.-case057
.globl case058
.type case058,@function
case058:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case058_branch:
jz case058_join
case058_move:
mov %rsi,%rdx
mov %r10,%r11
mov %r10,%r11
mov %rax,%rdx
case058_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case058,.-case058
.globl case059
.type case059,@function
case059:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case059_branch:
jz case059_join
case059_move:
mov %rdx,%r10
mov %r9,%rcx
mov %rcx,%r10
mov %r10,%r9
mov %rsi,%rax
mov %r9,%r8
mov %rdx,%r11
case059_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case059,.-case059
.globl case060
.type case060,@function
case060:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case060_branch:
jz case060_join
case060_move:
mov %rdx,%r10
mov %r10,%r11
mov %r8,%rax
mov %r8,%r10
mov %r10,%rax
mov %rdx,%rsi
mov %r10,%r10
mov %rdx,%r11
mov %rcx,%rsi
mov %rdx,%rsi
mov %r11,%rsi
mov %rcx,%rax
mov %r11,%r9
mov %r8,%r9
mov %rax,%rax
mov %r9,%r9
mov %rcx,%rax
mov %rax,%r11
mov %r11,%r9
mov %rax,%r8
mov %rsi,%r8
case060_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case060,.-case060
.globl case061
.type case061,@function
case061:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case061_branch:
jz case061_join
case061_move:
mov %r10,%rdx
mov %r8,%rax
mov %r8,%r11
mov %r9,%rdx
mov %rdx,%rax
mov %rcx,%r10
mov %rax,%r9
mov %r11,%r10
case061_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case061,.-case061
.globl case062
.type case062,@function
case062:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case062_branch:
jz case062_join
case062_move:
mov %r11,%r9
mov %r11,%r8
mov %rax,%rax
mov %r9,%r11
mov %rsi,%rcx
mov %r8,%r8
mov %rcx,%rdx
mov %rdx,%r10
mov %r8,%r8
case062_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case062,.-case062
.globl case063
.type case063,@function
case063:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case063_branch:
jz case063_join
case063_move:
mov %r11,%rsi
mov %rdx,%r8
mov %rcx,%r9
mov %r11,%rcx
mov %rcx,%rdx
mov %rdx,%r11
mov %r9,%rcx
mov %rsi,%r9
mov %r10,%rcx
case063_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case063,.-case063
.globl case064
.type case064,@function
case064:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case064_branch:
jz case064_join
case064_move:
mov %rsi,%r9
mov %r11,%r8
mov %rsi,%r10
mov %r10,%r9
mov %r9,%r11
case064_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case064,.-case064
.globl case065
.type case065,@function
case065:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case065_branch:
jz case065_join
case065_move:
mov %r11,%rdx
mov %r8,%r8
mov %rsi,%r11
mov %r9,%r9
mov %r8,%rcx
mov %r10,%r11
mov %r11,%r11
mov %rax,%r9
mov %rsi,%rax
mov %rcx,%r9
mov %rcx,%r10
mov %rcx,%r11
mov %r10,%rsi
mov %r8,%rcx
mov %rcx,%r8
mov %rcx,%r11
mov %rax,%r11
mov %rax,%r10
mov %rsi,%rdx
mov %rdx,%r10
mov %r9,%r10
mov %rsi,%rdx
case065_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case065,.-case065
.globl case066
.type case066,@function
case066:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case066_branch:
jz case066_join
case066_move:
mov %r10,%rcx
mov %r8,%rdx
mov %rax,%rcx
mov %rdx,%rsi
mov %rax,%r8
mov %r11,%rcx
mov %rax,%r9
mov %r11,%rdx
mov %r9,%r11
mov %rcx,%r9
mov %r8,%r9
mov %rdx,%r11
mov %rax,%r10
mov %rcx,%rax
mov %rsi,%r11
mov %r8,%r9
case066_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case066,.-case066
.globl case067
.type case067,@function
case067:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case067_branch:
jz case067_join
case067_move:
mov %rax,%rax
mov %r9,%rsi
mov %rsi,%r11
mov %rcx,%rsi
mov %r11,%r9
mov %rax,%r10
mov %rcx,%r8
mov %rsi,%rcx
mov %r11,%r9
mov %r10,%rax
mov %r10,%rdx
mov %r11,%rax
mov %rsi,%r11
mov %rdx,%r9
mov %r9,%r10
mov %r9,%r11
case067_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case067,.-case067
.globl case068
.type case068,@function
case068:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case068_branch:
jz case068_join
case068_move:
mov %r11,%r8
mov %rsi,%rsi
mov %r9,%rax
mov %r8,%r9
mov %r9,%r10
mov %r11,%r11
mov %rax,%rax
mov %rax,%r11
mov %r11,%r9
mov %r9,%rdx
mov %rdx,%rcx
mov %rcx,%rcx
mov %r11,%r11
mov %rsi,%rdx
mov %r8,%r10
mov %rcx,%rdx
mov %r8,%r9
mov %rsi,%r8
mov %r10,%r8
case068_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case068,.-case068
.globl case069
.type case069,@function
case069:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case069_branch:
jz case069_join
case069_move:
mov %r8,%r9
mov %r10,%rax
mov %rdx,%r10
mov %rsi,%rsi
mov %rcx,%r11
mov %rax,%rcx
mov %rdx,%rsi
mov %r11,%rcx
mov %rsi,%r10
mov %rax,%rcx
mov %rcx,%r11
mov %r11,%rcx
mov %rcx,%r8
mov %r8,%r8
mov %rcx,%rax
mov %r11,%r10
mov %r10,%r10
mov %r10,%rsi
case069_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case069,.-case069
.globl case070
.type case070,@function
case070:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case070_branch:
jz case070_join
case070_move:
mov %r8,%rsi
mov %r11,%rax
mov %r11,%r11
mov %rcx,%rdx
mov %rdx,%rdx
mov %rax,%r10
mov %r8,%rsi
mov %rax,%rcx
mov %rcx,%r11
mov %r11,%r11
mov %rcx,%rsi
mov %r10,%r9
mov %rax,%rax
mov %rdx,%r10
mov %rdx,%rcx
mov %r10,%r10
mov %r9,%rax
mov %r8,%r10
mov %rcx,%rcx
mov %rcx,%r10
mov %rsi,%r8
mov %r9,%r10
case070_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case070,.-case070
.globl case071
.type case071,@function
case071:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case071_branch:
jz case071_join
case071_move:
mov %r10,%rdx
mov %rdx,%rax
mov %r10,%r9
mov %r10,%rcx
mov %rdx,%rcx
mov %rdx,%r8
mov %r11,%rdx
mov %rax,%r11
case071_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case071,.-case071
.globl case072
.type case072,@function
case072:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case072_branch:
jz case072_join
case072_move:
mov %r11,%rsi
mov %r11,%rsi
mov %r11,%r8
mov %rax,%rcx
mov %rdx,%r9
mov %rdx,%r9
case072_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case072,.-case072
.globl case073
.type case073,@function
case073:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case073_branch:
jz case073_join
case073_move:
mov %r11,%r8
mov %r10,%r9
mov %rsi,%rcx
mov %rcx,%rsi
mov %r10,%r9
mov %r10,%rdx
mov %r10,%r11
mov %rax,%r8
mov %r9,%rsi
mov %rdx,%r9
mov %r9,%rdx
mov %r8,%r10
mov %rsi,%rdx
mov %r10,%r9
mov %r8,%rcx
mov %rsi,%rsi
mov %r11,%r9
mov %r11,%r10
case073_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case073,.-case073
.globl case074
.type case074,@function
case074:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case074_branch:
jz case074_join
case074_move:
mov %rsi,%r8
mov %rax,%r11
mov %rcx,%r11
mov %r8,%r9
mov %r11,%rax
mov %r11,%rdx
mov %rdx,%rcx
mov %rcx,%rdx
mov %rcx,%r9
mov %rsi,%r10
mov %rdx,%rcx
mov %r8,%rax
mov %rsi,%rdx
mov %r11,%r9
mov %rsi,%r9
mov %r8,%r8
mov %rax,%r10
mov %r10,%rsi
mov %rsi,%r10
mov %rsi,%r11
mov %r9,%r9
mov %r8,%r8
mov %rcx,%r10
mov %r8,%r10
mov %r8,%rdx
case074_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case074,.-case074
.globl case075
.type case075,@function
case075:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case075_branch:
jz case075_join
case075_move:
mov %rsi,%rax
mov %r11,%r11
mov %rcx,%rsi
mov %r8,%r10
mov %r8,%r9
mov %r9,%rdx
case075_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case075,.-case075
.globl case076
.type case076,@function
case076:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case076_branch:
jz case076_join
case076_move:
mov %rdx,%rdx
mov %rax,%rsi
mov %r9,%r8
mov %r8,%rcx
mov %rcx,%r11
mov %rsi,%rsi
mov %r9,%rcx
mov %rcx,%r10
mov %r8,%rax
mov %rsi,%r8
mov %rcx,%rax
mov %rsi,%r9
mov %r10,%r10
mov %rcx,%rcx
mov %rcx,%rcx
mov %r11,%r10
mov %rcx,%rdx
mov %rsi,%rcx
mov %r11,%rsi
mov %rsi,%rax
mov %rax,%rdx
mov %r10,%r10
mov %rsi,%r8
mov %r10,%rax
mov %r8,%rcx
mov %r11,%rcx
case076_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case076,.-case076
.globl case077
.type case077,@function
case077:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case077_branch:
jz case077_join
case077_move:
mov %rcx,%r11
mov %rsi,%r11
mov %r10,%r8
mov %r11,%rcx
mov %r10,%r10
mov %rsi,%r9
mov %rax,%rax
mov %rsi,%rax
mov %rcx,%rcx
mov %r9,%r11
mov %r9,%rsi
mov %rdx,%r9
mov %r8,%rax
mov %rsi,%r8
mov %rax,%rax
mov %r8,%rdx
mov %rsi,%r9
mov %r11,%rax
mov %rcx,%r9
mov %r9,%rcx
mov %rdx,%r8
case077_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case077,.-case077
.globl case078
.type case078,@function
case078:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case078_branch:
jz case078_join
case078_move:
mov %rax,%rdx
mov %r9,%rax
mov %r11,%r9
mov %r8,%r10
case078_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case078,.-case078
.globl case079
.type case079,@function
case079:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case079_branch:
jz case079_join
case079_move:
mov %rsi,%rcx
mov %rax,%r10
mov %r11,%rax
mov %r8,%rax
mov %r10,%rcx
mov %rax,%rsi
mov %r11,%rax
mov %rax,%rax
mov %r11,%r9
mov %rdx,%r10
mov %r11,%rdx
case079_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case079,.-case079
.globl case080
.type case080,@function
case080:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case080_branch:
jz case080_join
case080_move:
mov %rsi,%rcx
mov %rsi,%r11
mov %rsi,%rdx
mov %rdx,%rdx
mov %r8,%rsi
mov %r8,%rdx
mov %rax,%rdx
mov %rax,%r11
mov %r10,%r9
mov %r8,%rdx
mov %rdx,%rax
mov %r9,%rsi
mov %rcx,%rcx
mov %rsi,%rsi
mov %r10,%r10
mov %rsi,%r10
mov %r10,%r11
mov %r8,%r8
mov %rdx,%r8
mov %r8,%rdx
mov %r11,%r8
mov %r11,%rcx
case080_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case080,.-case080
.globl case081
.type case081,@function
case081:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case081_branch:
jz case081_join
case081_move:
mov %r8,%r11
mov %r11,%r8
mov %rcx,%r10
mov %r11,%r10
mov %r11,%rsi
mov %rsi,%rdx
mov %rcx,%rsi
mov %rcx,%r11
mov %rsi,%rcx
mov %r11,%r8
mov %r9,%rdx
mov %r9,%r10
mov %r8,%r10
mov %rsi,%rsi
case081_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case081,.-case081
.globl case082
.type case082,@function
case082:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case082_branch:
jz case082_join
case082_move:
mov %rsi,%rdx
mov %r8,%rdx
mov %r11,%rax
mov %rsi,%rdx
mov %rdx,%rcx
mov %r11,%r11
mov %r8,%rdx
mov %rax,%r10
mov %r10,%r11
mov %r10,%r10
mov %r8,%r10
mov %rax,%r11
mov %r10,%r11
mov %rsi,%rdx
mov %rsi,%r9
mov %rsi,%rdx
mov %r10,%rdx
mov %r8,%r8
mov %rcx,%r10
mov %rax,%rdx
case082_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case082,.-case082
.globl case083
.type case083,@function
case083:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case083_branch:
jz case083_join
case083_move:
mov %r11,%r10
mov %r8,%rsi
mov %rdx,%r11
mov %r9,%rsi
mov %rax,%rdx
case083_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case083,.-case083
.globl case084
.type case084,@function
case084:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case084_branch:
jz case084_join
case084_move:
mov %r11,%r8
mov %r8,%rcx
case084_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case084,.-case084
.globl case085
.type case085,@function
case085:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case085_branch:
jz case085_join
case085_move:
mov %rdx,%r8
mov %r10,%r9
mov %r10,%rsi
mov %rsi,%rax
mov %r8,%r8
mov %rax,%r8
mov %rdx,%rsi
mov %r10,%rcx
mov %r11,%rax
mov %r10,%r11
mov %rcx,%rcx
mov %rsi,%r11
case085_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case085,.-case085
.globl case086
.type case086,@function
case086:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case086_branch:
jz case086_join
case086_move:
mov %r8,%rsi
mov %rdx,%rcx
mov %r8,%r11
mov %r10,%r8
mov %r10,%r9
mov %rcx,%r9
mov %r11,%r8
mov %rsi,%r8
mov %r11,%rsi
mov %r8,%r9
mov %rdx,%rdx
mov %rdx,%rcx
mov %rax,%rcx
mov %rdx,%rax
mov %rcx,%rsi
case086_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case086,.-case086
.globl case087
.type case087,@function
case087:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case087_branch:
jz case087_join
case087_move:
mov %r9,%rcx
mov %r10,%rsi
mov %rsi,%rsi
mov %rax,%r11
mov %rcx,%r11
mov %r10,%r8
mov %rsi,%r11
mov %rsi,%rax
mov %r11,%r11
mov %r8,%r10
mov %rsi,%r8
mov %r10,%r10
mov %r10,%rax
mov %rsi,%rdx
mov %r8,%rsi
mov %r9,%rcx
mov %rdx,%rsi
mov %r9,%r10
mov %rcx,%rax
mov %rdx,%r11
mov %rax,%rsi
case087_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case087,.-case087
.globl case088
.type case088,@function
case088:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case088_branch:
jz case088_join
case088_move:
mov %rax,%rcx
mov %rax,%rcx
mov %r8,%r8
mov %r8,%r10
mov %rdx,%rdx
mov %rdx,%r10
case088_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case088,.-case088
.globl case089
.type case089,@function
case089:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case089_branch:
jz case089_join
case089_move:
mov %r10,%r9
mov %r11,%r11
case089_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case089,.-case089
.globl case090
.type case090,@function
case090:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case090_branch:
jz case090_join
case090_move:
mov %r9,%rdx
mov %r10,%rax
mov %r11,%rcx
mov %rax,%rdx
mov %rsi,%r11
mov %rdx,%r9
case090_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case090,.-case090
.globl case091
.type case091,@function
case091:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case091_branch:
jz case091_join
case091_move:
mov %rax,%r11
mov %r10,%rcx
mov %rsi,%r10
mov %rdx,%rsi
mov %rcx,%rsi
mov %rcx,%rsi
case091_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case091,.-case091
.globl case092
.type case092,@function
case092:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case092_branch:
jz case092_join
case092_move:
mov %rax,%r11
mov %r8,%rdx
mov %r11,%rcx
case092_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case092,.-case092
.globl case093
.type case093,@function
case093:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case093_branch:
jz case093_join
case093_move:
mov %r11,%rcx
case093_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case093,.-case093
.globl case094
.type case094,@function
case094:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case094_branch:
jz case094_join
case094_move:
mov %rax,%rsi
mov %r10,%r10
mov %rax,%rcx
mov %r11,%rsi
mov %rax,%rdx
mov %rcx,%r8
mov %r10,%r8
mov %r10,%rcx
mov %rsi,%rsi
mov %rcx,%r11
mov %rdx,%r9
mov %r10,%r10
mov %r11,%rax
mov %rdx,%r11
mov %r9,%rax
mov %rdx,%rcx
mov %r9,%r11
mov %rcx,%rsi
mov %rcx,%rcx
mov %rax,%rdx
mov %r11,%rax
mov %r11,%rdx
mov %rax,%rdx
mov %rax,%rsi
mov %rax,%rax
case094_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case094,.-case094
.globl case095
.type case095,@function
case095:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case095_branch:
jz case095_join
case095_move:
mov %r10,%r11
mov %r11,%r11
mov %rsi,%rcx
mov %r11,%rax
mov %r10,%rsi
mov %r11,%rsi
mov %r9,%r10
mov %r8,%r10
mov %rdx,%rsi
mov %rdx,%rcx
mov %r11,%r11
mov %r9,%r9
mov %rsi,%rax
mov %rcx,%rsi
mov %rsi,%r8
mov %rax,%r11
mov %rcx,%rsi
mov %rcx,%rcx
case095_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case095,.-case095
.globl case096
.type case096,@function
case096:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case096_branch:
jz case096_join
case096_move:
mov %rcx,%r8
mov %rsi,%rsi
mov %r10,%rsi
mov %r10,%r9
mov %r8,%rcx
mov %rax,%rdx
mov %rax,%rcx
mov %r11,%rsi
mov %r9,%rax
mov %rdx,%r8
mov %r9,%r10
mov %r9,%r9
mov %r8,%r10
mov %r8,%rax
mov %r11,%rsi
mov %r9,%rdx
mov %r10,%r8
mov %r11,%rdx
mov %r11,%r11
mov %rsi,%r8
mov %rsi,%r11
mov %r11,%rsi
mov %rax,%r11
case096_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case096,.-case096
.globl case097
.type case097,@function
case097:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case097_branch:
jz case097_join
case097_move:
mov %rsi,%r11
mov %r9,%r10
mov %rcx,%rcx
mov %rcx,%rax
case097_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case097,.-case097
.globl case098
.type case098,@function
case098:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case098_branch:
jz case098_join
case098_move:
mov %rcx,%r9
mov %rcx,%r8
mov %rdx,%rdx
mov %r8,%r9
mov %r8,%rcx
mov %r10,%rax
mov %rsi,%rax
mov %r11,%r11
mov %r8,%r9
mov %r11,%r11
mov %r10,%r10
mov %r9,%r10
mov %rcx,%r8
mov %r8,%r8
mov %rdx,%rsi
mov %rax,%r10
mov %r10,%rsi
mov %rdx,%rcx
case098_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case098,.-case098
.globl case099
.type case099,@function
case099:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case099_branch:
jz case099_join
case099_move:
mov %rdx,%r8
mov %r9,%r9
mov %r9,%rcx
mov %r11,%r8
mov %rsi,%r9
mov %r11,%r9
mov %rsi,%rdx
mov %rsi,%rsi
mov %r10,%rax
mov %rdx,%r8
case099_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case099,.-case099
.globl case100
.type case100,@function
case100:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case100_branch:
jz case100_join
case100_move:
mov %r8,%rsi
mov %r11,%r9
mov %rax,%r11
mov %r10,%rsi
mov %rdx,%r10
mov %r11,%rdx
mov %rsi,%rcx
mov %r10,%r10
mov %rcx,%rax
mov %rcx,%rdx
mov %r8,%rsi
mov %r9,%rsi
mov %rcx,%r9
mov %rsi,%rdx
mov %rdx,%rax
mov %r10,%rax
mov %rax,%rax
mov %rdx,%rcx
mov %r9,%rsi
mov %r10,%r11
mov %r9,%rsi
mov %r10,%rsi
mov %rsi,%r11
mov %r8,%rdx
mov %r10,%rdx
mov %rsi,%rcx
mov %rdx,%r9
mov %r11,%rax
mov %rax,%rdx
mov %r8,%rsi
case100_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case100,.-case100
.globl case101
.type case101,@function
case101:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case101_branch:
jz case101_join
case101_move:
mov %r10,%rsi
mov %r9,%r8
mov %rsi,%rax
mov %rax,%rcx
mov %r11,%rdx
mov %rcx,%r9
mov %rsi,%r11
mov %r9,%r10
mov %r10,%r11
mov %r10,%rdx
mov %rax,%r9
mov %r11,%rax
mov %rcx,%rcx
mov %r8,%r9
mov %r11,%r9
mov %r11,%rax
mov %r11,%r11
mov %rdx,%rsi
mov %r10,%rax
mov %r11,%rdx
mov %rax,%rsi
case101_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case101,.-case101
.globl case102
.type case102,@function
case102:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case102_branch:
jz case102_join
case102_move:
mov %rdx,%rdx
mov %rcx,%rcx
mov %rdx,%r9
mov %r10,%r9
mov %r8,%r11
mov %rsi,%rdx
case102_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case102,.-case102
.globl case103
.type case103,@function
case103:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case103_branch:
jz case103_join
case103_move:
mov %r9,%r10
mov %rsi,%rax
mov %r9,%rdx
mov %r11,%r10
mov %rcx,%r9
mov %r10,%rsi
mov %rdx,%rcx
mov %r8,%rsi
mov %rdx,%rcx
mov %rsi,%rax
mov %rsi,%r11
mov %rsi,%r8
mov %rcx,%rsi
mov %rdx,%rcx
mov %rax,%r9
mov %rsi,%r8
mov %rdx,%rsi
mov %r10,%r9
mov %rdx,%r8
mov %rax,%r11
mov %rax,%rsi
mov %r10,%r9
mov %rax,%r8
mov %r10,%rax
case103_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case103,.-case103
.globl case104
.type case104,@function
case104:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case104_branch:
jz case104_join
case104_move:
mov %r8,%r11
mov %rdx,%r10
mov %r10,%r10
mov %rax,%rcx
mov %r10,%r8
mov %rsi,%rdx
mov %r9,%rcx
mov %rax,%r11
mov %r8,%r8
mov %r9,%r9
mov %r8,%r9
mov %r10,%r9
mov %r11,%r9
mov %rcx,%rax
mov %r8,%rax
mov %r9,%rdx
mov %rcx,%rax
mov %r9,%r11
mov %rdx,%rdx
mov %rdx,%rdx
mov %r9,%rax
mov %rax,%rsi
mov %rax,%r8
mov %r8,%r8
mov %r9,%r11
case104_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case104,.-case104
.globl case105
.type case105,@function
case105:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case105_branch:
jz case105_join
case105_move:
mov %rax,%r9
mov %r10,%r10
mov %r10,%r8
mov %r9,%rcx
mov %r9,%r10
mov %r11,%r11
mov %rax,%r11
mov %r8,%rsi
mov %rdx,%rax
mov %rax,%rsi
mov %rsi,%rsi
mov %rsi,%r8
mov %rsi,%r11
mov %r11,%r10
mov %rcx,%r9
mov %rcx,%rdx
mov %r8,%rdx
case105_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case105,.-case105
.globl case106
.type case106,@function
case106:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case106_branch:
jz case106_join
case106_move:
mov %rcx,%rax
mov %rcx,%rdx
mov %r11,%r8
mov %r10,%rax
mov %rcx,%rcx
mov %rax,%rcx
mov %rdx,%rcx
mov %r9,%rcx
mov %rdx,%r11
mov %rax,%r10
mov %rax,%r10
mov %r9,%rsi
mov %r9,%rax
mov %r8,%r8
mov %rcx,%rsi
mov %rcx,%r10
mov %r11,%r8
mov %r9,%rax
case106_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case106,.-case106
.globl case107
.type case107,@function
case107:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case107_branch:
jz case107_join
case107_move:
mov %r10,%r10
mov %r11,%r9
mov %r8,%rsi
mov %rdx,%rdx
mov %r8,%rcx
mov %r8,%rdx
mov %rsi,%rax
mov %r8,%r11
mov %r8,%rax
mov %rsi,%rdx
mov %rax,%r9
mov %rdx,%r10
mov %r11,%r8
mov %rdx,%r10
mov %r11,%r11
mov %r9,%r8
mov %rsi,%rcx
mov %rcx,%r9
mov %rsi,%r10
mov %r11,%r8
mov %r8,%r11
mov %r9,%r9
mov %rsi,%r11
case107_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case107,.-case107
.globl case108
.type case108,@function
case108:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case108_branch:
jz case108_join
case108_move:
mov %r8,%rax
mov %r11,%rcx
mov %rax,%rdx
mov %r9,%rsi
mov %r10,%r9
mov %rcx,%r11
mov %r9,%rcx
mov %rax,%rcx
mov %r10,%r8
mov %rdx,%rax
mov %rsi,%rsi
mov %rdx,%rax
mov %rax,%rdx
mov %rsi,%rax
mov %r11,%rsi
mov %rdx,%r9
mov %r11,%rdx
mov %r11,%rax
mov %rcx,%rsi
mov %rsi,%rdx
mov %rdx,%r11
mov %rcx,%rsi
mov %rcx,%r10
mov %rsi,%r10
mov %r11,%r11
mov %rcx,%r10
mov %r10,%r8
case108_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case108,.-case108
.globl case109
.type case109,@function
case109:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case109_branch:
jz case109_join
case109_move:
mov %rsi,%rcx
mov %rsi,%r8
mov %rax,%rcx
mov %rax,%rax
mov %rcx,%r9
mov %rax,%rdx
mov %r9,%r11
mov %rsi,%rsi
mov %r9,%r9
mov %r10,%rdx
mov %r10,%r10
mov %rcx,%r8
mov %r11,%r9
mov %r9,%r9
mov %rdx,%r10
mov %r8,%rsi
mov %rax,%rdx
mov %rax,%rsi
mov %rdx,%rcx
mov %rax,%rdx
mov %rax,%rdx
mov %rax,%rcx
mov %rdx,%rdx
mov %r10,%rsi
mov %rax,%r10
mov %r11,%r9
mov %rcx,%rcx
mov %rsi,%r10
mov %rsi,%rdx
mov %r9,%r10
case109_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case109,.-case109
.globl case110
.type case110,@function
case110:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case110_branch:
jz case110_join
case110_move:
mov %r9,%r10
mov %rax,%rax
mov %r8,%r10
mov %rsi,%r10
mov %rax,%rax
mov %r10,%rcx
mov %rdx,%r8
mov %rcx,%rcx
mov %rax,%rcx
mov %rsi,%rdx
mov %rdx,%rsi
mov %r9,%r8
mov %r8,%rcx
mov %rcx,%rcx
mov %r10,%rax
mov %rax,%rcx
mov %r10,%r11
mov %rsi,%r10
mov %rcx,%r8
mov %r8,%r9
mov %r8,%rsi
mov %rcx,%r9
mov %r8,%rdx
mov %r9,%r10
mov %rsi,%r10
mov %r8,%r8
mov %r8,%rcx
mov %r9,%rdx
mov %rcx,%r8
mov %rax,%rsi
mov %r9,%r11
case110_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case110,.-case110
.globl case111
.type case111,@function
case111:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case111_branch:
jz case111_join
case111_move:
mov %rdx,%r8
mov %rdx,%r11
mov %rsi,%r9
mov %r11,%rdx
mov %rdx,%r10
mov %rax,%r11
mov %r9,%r10
mov %rsi,%rdx
mov %rdx,%rcx
mov %r10,%r9
mov %rsi,%r10
mov %rsi,%r8
mov %r10,%r9
mov %rax,%rax
mov %r8,%rdx
mov %rsi,%rdx
mov %rcx,%r8
mov %rcx,%r10
mov %rax,%r8
mov %rdx,%r9
mov %rcx,%rdx
mov %r11,%r11
mov %r8,%rdx
mov %r11,%rax
mov %rcx,%r11
mov %rax,%rax
mov %rdx,%rsi
mov %r11,%r8
mov %r11,%rcx
mov %rax,%r8
mov %r10,%r11
mov %rdx,%rdx
case111_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case111,.-case111
.globl case112
.type case112,@function
case112:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case112_branch:
jz case112_join
case112_move:
mov %rax,%rcx
mov %rdx,%rsi
mov %r8,%rsi
mov %rcx,%rax
mov %rsi,%rsi
mov %rsi,%rax
mov %rcx,%rcx
mov %rsi,%rdx
mov %r11,%r9
mov %r8,%r10
mov %rcx,%r8
mov %rcx,%r10
mov %rax,%r9
mov %r9,%rdx
mov %rax,%r10
mov %rax,%rsi
case112_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case112,.-case112
.globl case113
.type case113,@function
case113:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case113_branch:
jz case113_join
case113_move:
mov %r8,%r8
mov %rsi,%r11
mov %rcx,%rdx
mov %r9,%rax
mov %rsi,%r9
mov %rsi,%rax
mov %r9,%rcx
mov %rax,%r9
mov %rdx,%r8
mov %rsi,%r10
mov %r9,%r11
mov %r10,%r10
mov %r9,%rax
mov %rcx,%r8
mov %r8,%rcx
mov %rax,%rdx
case113_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case113,.-case113
.globl case114
.type case114,@function
case114:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case114_branch:
jz case114_join
case114_move:
mov %r10,%r10
mov %rdx,%r11
mov %rdx,%rsi
mov %rcx,%rsi
mov %rcx,%rcx
mov %r8,%r9
mov %r11,%rcx
mov %rax,%r8
mov %r9,%rdx
mov %r11,%r11
mov %r9,%rdx
mov %rcx,%r8
mov %r10,%r10
mov %r11,%r8
mov %r11,%rax
mov %r9,%r10
mov %rcx,%rdx
mov %r11,%rsi
mov %rax,%r9
mov %rcx,%r11
mov %r11,%rdx
mov %r8,%rdx
case114_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case114,.-case114
.globl case115
.type case115,@function
case115:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case115_branch:
jz case115_join
case115_move:
mov %r9,%rsi
mov %rax,%r9
mov %rcx,%rax
mov %r9,%r10
mov %r9,%rax
mov %rax,%r8
mov %r9,%rsi
mov %rdx,%r8
mov %r11,%rcx
case115_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case115,.-case115
.globl case116
.type case116,@function
case116:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case116_branch:
jz case116_join
case116_move:
mov %r11,%rcx
mov %rax,%r11
mov %r11,%rsi
mov %rsi,%rcx
mov %r9,%r11
mov %r11,%r10
mov %r10,%r9
mov %r11,%rdx
mov %rdx,%r11
mov %r8,%rcx
mov %rdx,%rax
mov %rsi,%r8
mov %rsi,%rax
mov %rax,%rax
mov %r9,%rax
mov %rdx,%rcx
mov %rdx,%rdx
mov %r8,%rax
case116_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case116,.-case116
.globl case117
.type case117,@function
case117:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case117_branch:
jz case117_join
case117_move:
mov %r10,%rax
mov %rcx,%r10
mov %rsi,%r9
case117_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case117,.-case117
.globl case118
.type case118,@function
case118:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case118_branch:
jz case118_join
case118_move:
mov %r10,%rcx
mov %r11,%rcx
mov %r8,%r11
mov %r10,%r8
mov %r9,%r8
mov %rsi,%r11
mov %r11,%rdx
mov %r8,%r10
mov %r10,%rsi
mov %r11,%r10
mov %rsi,%r10
mov %r9,%r9
mov %r11,%r8
mov %r8,%rax
mov %rcx,%rsi
mov %r8,%r8
mov %r8,%r11
mov %rcx,%rdx
mov %r8,%rdx
mov %rsi,%r10
mov %r8,%rcx
mov %r8,%rdx
mov %r10,%rsi
mov %r8,%r8
mov %r9,%r8
mov %rsi,%r11
mov %r8,%r9
mov %r11,%rax
mov %r9,%r8
mov %rcx,%r10
case118_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case118,.-case118
.globl case119
.type case119,@function
case119:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case119_branch:
jz case119_join
case119_move:
mov %r9,%r9
mov %r11,%r10
mov %rcx,%r10
mov %r9,%rdx
mov %r11,%r11
mov %rdx,%r9
mov %rax,%r9
mov %rax,%rdx
mov %r11,%rax
mov %r10,%r11
mov %r11,%rdx
mov %rcx,%rax
mov %rcx,%rsi
mov %r11,%r11
mov %rax,%r10
mov %r9,%r9
mov %r11,%r9
mov %rdx,%rcx
mov %r10,%rcx
mov %rcx,%rsi
mov %r10,%r11
mov %r8,%r11
mov %rsi,%rcx
case119_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case119,.-case119
.globl case120
.type case120,@function
case120:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case120_branch:
jz case120_join
case120_move:
mov %r10,%rsi
mov %rsi,%r10
mov %rdx,%rcx
mov %r10,%r9
mov %r8,%rax
mov %r8,%rdx
mov %rsi,%rsi
mov %r8,%r9
mov %r10,%r10
mov %rsi,%rsi
mov %rcx,%rdx
case120_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case120,.-case120
.globl case121
.type case121,@function
case121:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case121_branch:
jz case121_join
case121_move:
mov %rax,%rdx
mov %rax,%rsi
mov %rdx,%rcx
mov %rdx,%rax
mov %r8,%rax
mov %rdx,%r9
mov %r8,%rax
mov %rsi,%r11
mov %r9,%r11
mov %r11,%r10
mov %rsi,%r11
mov %rcx,%r8
case121_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case121,.-case121
.globl case122
.type case122,@function
case122:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case122_branch:
jz case122_join
case122_move:
mov %r8,%r9
mov %rdx,%r8
mov %rdx,%rax
mov %rax,%rax
mov %rax,%r9
mov %r10,%r9
mov %rcx,%r10
mov %rcx,%r10
mov %r9,%r9
mov %rdx,%rsi
mov %rsi,%rsi
mov %r11,%rcx
mov %r9,%rcx
mov %r10,%r9
mov %rax,%r8
mov %rax,%rax
mov %r8,%r10
mov %r10,%r11
case122_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case122,.-case122
.globl case123
.type case123,@function
case123:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case123_branch:
jz case123_join
case123_move:
mov %r10,%r9
mov %rcx,%rsi
mov %rdx,%r11
mov %rax,%rsi
mov %rdx,%r10
mov %r9,%r9
mov %rsi,%r11
mov %r9,%rsi
mov %r10,%r8
mov %r10,%r9
mov %rdx,%r8
mov %r10,%r11
mov %rdx,%rcx
mov %r8,%r8
case123_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case123,.-case123
.globl case124
.type case124,@function
case124:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case124_branch:
jz case124_join
case124_move:
mov %rdx,%rdx
mov %r9,%r9
mov %r8,%rsi
mov %rsi,%r10
mov %rax,%rsi
mov %r8,%rdx
mov %rdx,%rax
mov %rsi,%r10
mov %rdx,%r8
mov %r8,%rsi
mov %r10,%rcx
case124_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case124,.-case124
.globl case125
.type case125,@function
case125:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case125_branch:
jz case125_join
case125_move:
mov %r8,%rcx
mov %r8,%rsi
mov %rax,%rcx
mov %r11,%r10
mov %r8,%rdx
mov %r10,%r8
mov %r9,%r9
mov %rax,%rdx
mov %rcx,%rsi
mov %rax,%rdx
mov %rsi,%r10
mov %rdx,%rsi
mov %rdx,%r9
mov %r8,%rdx
mov %r10,%rsi
mov %rcx,%rcx
mov %rax,%rax
mov %r10,%r11
mov %r8,%rcx
mov %r8,%rdx
mov %r9,%r9
mov %rsi,%r9
mov %rsi,%rsi
mov %rdx,%r10
case125_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case125,.-case125
.globl case126
.type case126,@function
case126:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case126_branch:
jz case126_join
case126_move:
mov %r9,%rdx
mov %r9,%rsi
mov %r9,%r9
mov %r11,%rcx
mov %rax,%r9
mov %rsi,%r10
mov %rcx,%rdx
mov %rax,%rcx
case126_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case126,.-case126
.globl case127
.type case127,@function
case127:
.cfi_startproc
test %esi,%esi
mov 0(%rdi),%rax
mov 8(%rdi),%rcx
mov 16(%rdi),%rdx
mov 24(%rdi),%rsi
mov 32(%rdi),%r8
mov 40(%rdi),%r9
mov 48(%rdi),%r10
mov 56(%rdi),%r11
case127_branch:
jz case127_join
case127_move:
mov %r8,%r11
mov %rdx,%r8
mov %rcx,%r8
mov %rdx,%rcx
mov %r9,%rcx
mov %rdx,%r9
mov %r10,%r8
mov %r11,%r10
mov %rcx,%rdx
mov %r9,%r8
mov %rcx,%r10
mov %r10,%rsi
mov %rax,%r11
mov %r10,%rsi
mov %rsi,%r8
mov %rax,%r10
mov %r11,%r11
mov %rcx,%r8
mov %r11,%rdx
mov %rax,%r10
mov %rax,%rax
mov %rax,%r9
mov %r9,%rdx
mov %r8,%rax
mov %r8,%rcx
mov %rcx,%rdx
mov %r8,%rax
mov %r8,%rcx
mov %rdx,%r10
mov %rcx,%rcx
mov %rcx,%r11
case127_join:
mov %rax,0(%rdi)
mov %rcx,8(%rdi)
mov %rdx,16(%rdi)
mov %rsi,24(%rdi)
mov %r8,32(%rdi)
mov %r9,40(%rdi)
mov %r10,48(%rdi)
mov %r11,56(%rdi)
ret
.cfi_endproc
.size case127,.-case127
.section .note.GNU-stack,"",@progbits
