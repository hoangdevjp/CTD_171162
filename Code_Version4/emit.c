/* Shared RV32IM instruction formatting. t4 is reserved for long offsets. */
#include <stdarg.h>
#include <string.h>
#include "riscv.h"
const char *args[8]={"a0","a1","a2","a3","a4","a5","a6","a7"};
static FILE *stream;
static int division;
int lines;

void output(FILE *f) { stream=f; }
void emit(const char *fmt, ...) {
  ++lines;
  if (!stream) return;
  va_list ap;
  va_start(ap,fmt);
  vfprintf(stream,fmt,ap);
  va_end(ap);
  fputc('\n',stream);
}
int fits(int n) { return -2048<=n && n<=2047; }
int align16(int n) { return (n+15)&~15; }

void move(const char *to,const char *from) {
  if (strcmp(to,from)) emit("    mv %s, %s",to,from);
}
void offset(const char *rd,const char *rs,int n) {
  if (!n) move(rd,rs);
  else if (fits(n)) emit("    addi %s, %s, %d",rd,rs,n);
  else {
    emit("    li t4, %d",n);
    emit("    add %s, %s, t4",rd,rs);
  }
}
void mem(const char *op,const char *reg,int n,const char *base) {
  if (!fits(n)) {
    offset("t4",base,n);
    base="t4"; n=0;
  }
  emit("    %s %s, %d(%s)",op,reg,n,base);
}
const char *scopeBase(int levels,const char *scratch) {
  const char *base="s0";
  while (levels-->0) {
    mem("lw",scratch,12,base);
    base=scratch;
  }
  return base;
}
void syscall(int service) {
  emit("    li a7, %d",service);
  emit("    ecall");
}
void guardDiv(const char *d,int pc) {
  if (stream) division=1;
  emit("    bne %s, zero, div_ok_%d",d,pc);
  emit("    j div_zero");
  emit("div_ok_%d:",pc);
}
void finish(void) {
  if (division) {
    emit("div_zero:");
    emit("    la a0, msg_div");
    syscall(4);
    syscall(10);
    emit(".data");
    emit("msg_div: .asciz \"Runtime error: Divide by zero!\\n\"");
  }
}
