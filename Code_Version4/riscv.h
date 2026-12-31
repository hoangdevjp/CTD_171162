#ifndef KPL_RISCV_H
#define KPL_RISCV_H

#include <stdio.h>
#include "ir.h"

void riscvEmitProgram(const IrProgram *prog, FILE *out);

/* Shared helpers in emit.c */
extern const char *args[8];
extern int lines;
void output(FILE *f);
void emit(const char *fmt, ...);
int fits(int n);
int align16(int n);
void move(const char *to, const char *from);
void offset(const char *rd, const char *rs, int n);
void mem(const char *op, const char *reg, int n, const char *base);
const char *scopeBase(int levels, const char *scratch);
void syscall(int service);
void guardDiv(const char *d, int id);
void finish(void);

#endif
