#ifndef KPL_RISCV_H
#define KPL_RISCV_H
#include <stdio.h>
#include "symtab.h"

/* A Value describes a current RV32 location, never a sequence of operations.
 * A Place describes an assignable object, possibly through a computed pointer. */
typedef enum { TEMP, IMMEDIATE, FIXED } Storage;
typedef struct {
  Type *type;
  Storage storage;
  int number;
  const char *reg;
} Value;
typedef struct {
  Type *type;
  int levels, word, indirect;
  const char *reg;
  Value pointer;
} Place;

void startPass(FILE *assembly);
int newRoutine(void);
void beginRoutine(Scope *scope);
void endRoutine(void);
int label(void);
Place locate(Object *obj, int byReference);
Place indexed(Place p, Value index);
Value addressOf(Place p);
Value load(Place p);
void store(Place p, Value v);
void release(Value v);
Value literal(Type *type, int n);
Value binary(TokenType op, Value a, Value b, const char *target);
void branchFalse(TokenType op, Value a, Value b, int dest);
Value invoke(Object *obj, Value *values, int n);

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
