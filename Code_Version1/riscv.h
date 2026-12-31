#ifndef KPL_RISCV_H
#define KPL_RISCV_H
#include "symtab.h"
#define CODE_SIZE 10000
#define NREG 4

typedef struct {
  char name[MAX_IDENT_LEN+1];
  int array, escapes, uses;
  const char *reg;
} Slot;

typedef struct {
  char name[MAX_IDENT_LEN+1];
  int id, parent, start, end, words, argc, function;
  int peak, bytes, leaf, io, nonlocal, reachable, saved, frameless;
  Slot *slot;
} Routine;

extern Routine routines[CODE_SIZE];
extern Instruction *ir;
extern int labels[CODE_SIZE];
extern Routine *fn;
extern const char *args[8];

void fail(const char *reason);
void recordBlock(Scope *s, int pc);
void recordFrame(Scope *s, CodeBlock *b);
void analyse(CodeBlock *b);
void riscv(FILE *out, CodeBlock *b);
void allocate(CodeBlock *b);

int fits(int n);
int align16(int n);
void output(FILE *f);
void emit(const char *fmt, ...);
void move(const char *to, const char *from);
void offset(const char *rd, const char *rs, int delta);
void mem(const char *op, const char *reg, int bytes, const char *base);
const char *scopeBase(int levels, const char *scratch);
void syscall(int service);
void guardDiv(const char *divisor, int pc);
void finish(void);
int fold(enum OpCode op, int a, int b, int *result);
int immediate(enum OpCode op, const char *dst, const char *src, int n);
void jumpFalse(enum OpCode op, const char *a, const char *b, int pc, int target);
#endif
