/* Direct RV32IM emitter. During the measurement pass emit() counts lines
 * without writing them. Only per-routine facts survive between parses. */
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include "riscv.h"

extern SymTab *symtab;
extern Type *intType;
extern Object *readiFunction, *readcFunction;
extern Object *writeiProcedure, *writecProcedure, *writelnProcedure;

typedef struct {
  int peak, length;
} Plan;

static Plan *plans, *fn;
static int capacity, routineCount, writing, serial;
static int id, words, bytes, framed;
static unsigned char *busy;
static int tempCount;

static void *checked(void *p) {
  if (!p) { fprintf(stderr, "Out of memory\n"); exit(EXIT_FAILURE); }
  return p;
}

int newRoutine(void) {
  if (routineCount == capacity) {
    capacity = capacity ? 2 * capacity : 16;
    plans = checked(realloc(plans, capacity * sizeof(Plan)));
  }
  if (!writing) plans[routineCount] = (Plan){0};
  return routineCount++;
}

static int routine(Scope *s) {
  Object *o = s->owner;
  if (o->kind == OBJ_PROGRAM) return o->progAttrs->routineId;
  if (o->kind == OBJ_FUNCTION) return o->funcAttrs->routineId;
  return o->procAttrs->routineId;
}

static int distanceTo(Scope *home) {
  int n = 0;
  for (Scope *s = symtab->currentScope; s != home; s = s->outer) ++n;
  return n;
}

int label(void) { return serial++; }
void startPass(FILE *assembly) {
  writing = assembly != NULL;
  output(assembly);
  serial = 0;
  if (writing) {
    emit(".text");
    emit(".globl main");
    if (routineCount > 1) emit("    j main");
  }
  routineCount = 0;
}


void beginRoutine(Scope *s) {
  id = routine(s);
  words = s->frameSize;
  lines = 0;
  fn = &plans[id];
  if (!writing) return;
  Object *o = s->owner;
  int argc = o->kind == OBJ_FUNCTION ? o->funcAttrs->paramCount :
             o->kind == OBJ_PROCEDURE ? o->procAttrs->paramCount : 0;
  framed = 1;
  bytes = align16(4*(words + fn->peak));
  if (id) emit("\nP%d_%s:", id, o->name);
  else emit("main:");
  emit("    # %s: frame %d bytes", o->name, bytes);
  if (framed) {
    if (!id) emit("    andi sp, sp, -16");
    offset("sp", "sp", -bytes);
    if (id) {
      mem("sw", "s0", 4, "sp");
      mem("sw", "ra", 8, "sp");
      mem("sw", "t5", 12, "sp");
    }
    move("s0", "sp");
  }
  for (int i = 0; i < argc; ++i) {
    const char *a = i < 8 ? args[i] : "t6";
    if (i >= 8) mem("lw", a, bytes + 4*(i-8), "s0");
    mem("sw", a, 16+4*i, "s0");
  }
}

void endRoutine(void) {
  for (int i = 0; i < tempCount; ++i) if (busy[i]) {
    fprintf(stderr, "Unreleased temporary %d\n", i); exit(EXIT_FAILURE);
  }
  if (!writing) { fn->length = lines; return; }
  if (!id) { syscall(10); return; }
  if (symtab->currentScope->owner->kind == OBJ_FUNCTION) {
    mem("lw", "a0", 0, "s0");
  }
  if (framed) {
    mem("lw", "ra", 8, "sp");
    mem("lw", "s0", 4, "sp");
    offset("sp", "sp", bytes);
  }
  emit("    ret");
}

/* Allocation is by first free location. Values can be released in any order. */
static const char *temps[] = {"t0","t1","t2","t3"};
static Value reserve(Type *type, const char *target) {
  if (target) return (Value){type, FIXED, 0, target};
  int k = 0;
  while (k < tempCount && busy[k]) ++k;
  if (k == tempCount) {
    tempCount += 16;
    busy = checked(realloc(busy, tempCount));
    memset(busy+k, 0, 16);
  }
  busy[k] = 1;
  if (!writing && k >= fn->peak) fn->peak = k+1;
  if (writing && k >= fn->peak) {
    fprintf(stderr, "Temporary allocation exceeds measured frame\n"); exit(EXIT_FAILURE);
  }
  return (Value){type, TEMP, k, k < 4 ? temps[k] : NULL};
}

void release(Value v) {
  if (v.storage == TEMP) busy[v.number] = 0;
}

static int home(int k) { return 4*(words+k); }
static const char *readValue(Value v, const char *scratch) {
  if (v.reg) return v.reg;
  if (v.storage == IMMEDIATE) {
    if (!v.number) return "zero";
    emit("    li %s, %d", scratch, v.number);
    return scratch;
  }
  mem("lw", scratch, home(v.number), "s0");
  return scratch;
}

static void put(Value dest, const char *src) {
  if (dest.reg) move(dest.reg, src);
  else mem("sw", src, home(dest.number), "s0");
}

Value literal(Type *type, int n) {
  return (Value){type, IMMEDIATE, n, NULL};
}


/* A direct scalar has a known offset. A reference parameter or indexed
 * element has an address which must stay live across the right-hand side. */
Place locate(Object *o, int byReference) {
  Scope *s;
  Place p = {0};
  int ref = 0;
  if (o->kind == OBJ_VARIABLE) {
    s = o->varAttrs->scope;
    p.word = o->varAttrs->localOffset;
    p.type = o->varAttrs->type;
  } else if (o->kind == OBJ_PARAMETER) {
    s = o->paramAttrs->scope;
    p.word = o->paramAttrs->localOffset;
    p.type = o->paramAttrs->type;
    ref = o->paramAttrs->kind == PARAM_REFERENCE;
  } else {
    s = o->funcAttrs->scope;
    p.type = o->funcAttrs->returnType;
  }
  p.levels = distanceTo(s);
  (void)byReference;
  if (ref) {
    p.pointer = load(p);
    p.reg = NULL;
    p.indirect = 1;
  }
  return p;
}

Value addressOf(Place p) {
  if (p.indirect) return p.pointer;
  Value v = reserve(intType, NULL);
  const char *rd = v.reg ? v.reg : "t5";
  offset(rd, scopeBase(p.levels, "t6"), 4*p.word);
  put(v, rd);
  return v;
}

Place indexed(Place p, Value index) {
  Type *element = p.type->elementType;
  Value stride = literal(intType, 4*sizeOfType(element));
  Value displacement = binary(SB_TIMES, index, stride, NULL);
  Value base = addressOf(p);
  Value ptr = binary(SB_PLUS, base, displacement, NULL);
  return (Place){.type = element, .indirect = 1, .pointer = ptr};
}

Value load(Place p) {
  Value v = reserve(p.type, NULL);
  const char *rd = v.reg ? v.reg : "t5";
  const char *base = p.indirect ? readValue(p.pointer, "t6") : scopeBase(p.levels, "t6");
  mem("lw", rd, p.indirect ? 0 : 4*p.word, base);
  put(v, rd);
  return v;
}

void store(Place p, Value v) {
  const char *src = readValue(v, "t5");
  const char *base = p.indirect ? readValue(p.pointer, "t6") : scopeBase(p.levels, "t6");
  mem("sw", src, p.indirect ? 0 : 4*p.word, base);
  release(v);
}

/* Use RV32 wraparound even on hosts where signed overflow is undefined. */
static int folded(TokenType op, int a, int b) {
  if (op == SB_PLUS) return (int32_t)((uint32_t)a + (uint32_t)b);
  if (op == SB_MINUS) return (int32_t)((uint32_t)a - (uint32_t)b);
  if (op == SB_TIMES) return (int32_t)((uint32_t)a * (uint32_t)b);
  return (int32_t)((int64_t)a / b);
}

Value binary(TokenType op, Value a, Value b, const char *target) {
  if (a.storage == IMMEDIATE && b.storage == IMMEDIATE &&
      (op != SB_SLASH || b.number))
    return literal(intType, folded(op, a.number, b.number));
  if ((op == SB_PLUS || op == SB_TIMES) && a.storage == IMMEDIATE) {
    Value t = b; b = a; a = t;
  }
  const char *x = readValue(a, "t5");
  release(a);
  release(b);
  Value v = reserve(intType, target);
  const char *rd = v.reg ? v.reg : "t5";
  if (b.storage == IMMEDIATE) {
    int n = b.number;
    if ((op == SB_PLUS && fits(n)) || (op == SB_MINUS && n >= -2047 && n <= 2048)) {
      offset(rd, x, op == SB_PLUS ? n : -n);
      put(v, rd);
      return v;
    }
    if (op == SB_TIMES && n > 0 && !(n & (n-1))) {
      int shift = 0;
      while (n > 1) { ++shift; n >>= 1; }
      if (shift) emit("    slli %s, %s, %d", rd, x, shift);
      else move(rd, x);
      put(v, rd);
      return v;
    }
  }
  const char *y = readValue(b, "t6");
  const char *mnemonic = op == SB_PLUS ? "add" : op == SB_MINUS ? "sub" :
                         op == SB_TIMES ? "mul" : "div";
  if (op == SB_SLASH && (b.storage != IMMEDIATE || !b.number)) guardDiv(y, label());
  emit("    %s %s, %s, %s", mnemonic, rd, x, y);
  put(v, rd);
  return v;
}

void branchFalse(TokenType op, Value a, Value b, int dest) {
  const char *x = readValue(a, "t5");
  const char *y = readValue(b, "t6");
  if (op == SB_GT || op == SB_LE) { const char *t = x; x = y; y = t; }
  const char *yes = op == SB_EQ ? "beq" : op == SB_NEQ ? "bne" :
                    op == SB_LT || op == SB_GT ? "blt" : "bge";
  const char *no = op == SB_EQ ? "bne" : op == SB_NEQ ? "beq" :
                   op == SB_LT || op == SB_GT ? "bge" : "blt";
  /* Conditional branches have a smaller reach than j. For a long body,
   * branch over a jump, so the conditional target is always nearby. */
  if (fn->length > 450) {
    int skip = label();
    emit("    %s %s, %s, L%d", yes, x, y, skip);
    emit("    j L%d", dest);
    emit("L%d:", skip);
  } else emit("    %s %s, %s, L%d", no, x, y, dest);
  release(a);
  release(b);
}

static void preserveLive(const char *op) {
  for (int k = 0; k < 4 && k < tempCount; ++k)
    if (busy[k]) mem(op, temps[k], home(k), "s0");
}

Value invoke(Object *o, Value *values, int n) {
  int function = o->kind == OBJ_FUNCTION;
  int service = o == readiFunction ? 5 : o == readcFunction ? 12 :
                o == writeiProcedure ? 1 : o == writecProcedure || o == writelnProcedure ? 11 : 0;
  int extra = n > 8 ? align16(4*(n-8)) : 0;
  if (extra) offset("sp", "sp", -extra);
  for (int i = 0; i < n; ++i) {
    Value v = values[i];
    if (i < 8 && v.storage == IMMEDIATE) emit("    li %s, %d", args[i], v.number);
    else if (i < 8) move(args[i], readValue(v, "t6"));
    else mem("sw", readValue(v, "t6"), 4*(i-8), "sp");
    release(v);
  }
  if (service) {
    if (o == writelnProcedure) emit("    li a0, 10");
    syscall(service);
  } else {
    Scope *callee = function ? o->funcAttrs->scope : o->procAttrs->scope;
    int dest = routine(callee);
    preserveLive("sw");
    move("t5", scopeBase(distanceTo(callee->outer), "t5"));
    emit("    jal ra, P%d_%s", dest, o->name);
    preserveLive("lw");
  }
  if (extra) offset("sp", "sp", extra);
  if (!function) return (Value){0};
  Value result = reserve(o->funcAttrs->returnType, NULL);
  put(result, "a0");
  return result;
}
