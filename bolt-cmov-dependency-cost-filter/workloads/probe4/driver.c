
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef uint64_t (*kernel)(const unsigned char *, size_t);
extern uint64_t independent_branch(const unsigned char *, size_t);
extern uint64_t independent_cmov(const unsigned char *, size_t);
extern uint64_t chain_branch(const unsigned char *, size_t);
extern uint64_t chain_cmov(const unsigned char *, size_t);
int main(int argc, char **argv) {
  if (argc != 4) { fprintf(stderr,"usage: probe MODE PERCENT SEED\n"); return 2; }
  const char *names[] = {"independent_branch", "independent_cmov", "chain_branch", "chain_cmov"};
  kernel functions[] = {independent_branch, independent_cmov, chain_branch, chain_cmov};
  kernel f = NULL;
  for (unsigned i=0; i<4; ++i) if (!strcmp(argv[1], names[i])) f=functions[i];
  unsigned percent=(unsigned)strtoul(argv[2],NULL,10);
  uint64_t state=strtoull(argv[3],NULL,10);
  if (!f || percent>100 || !state) return 2;
  const size_t n=1<<20;
  unsigned char *data=malloc(n);
  if (!data) return 3;
  uint64_t expected=1, tail=1;
  for (size_t i=0;i<n;++i) {
    state ^= state << 13; state ^= state >> 7; state ^= state << 17;
    data[i]=(state%100)<percent;
    if (data[i]) tail=expected;
    expected+=tail;
    expected=(expected<<7)|(expected>>57);
    expected+=1;
  }
  for(unsigned i=0;i<4;++i) {
    if(functions[i](data,0)!=1 || functions[i](data,n)!=expected) return 4;
  }
  volatile uint64_t checksum=0;
  for(unsigned r=0;r<200;++r) {
    uint64_t result=f(data,n);
    if(result!=expected) return 5;
    checksum+=result;
  }
  printf("%s percent=%u checksum=%llu\n",argv[1],percent,(unsigned long long)checksum);
  free(data);
  return 0;
}
