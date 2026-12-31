#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "ir.h"

static void *xcalloc(size_t n, size_t sz) {
  void *p = calloc(n ? n : 1, sz);
  if (!p) { fprintf(stderr, "Out of memory\n"); exit(EXIT_FAILURE); }
  return p;
}

static void *xrealloc(void *ptr, size_t sz) {
  void *p = realloc(ptr, sz);
  if (!p) { fprintf(stderr, "Out of memory\n"); exit(EXIT_FAILURE); }
  return p;
}

static TacVal vNone(void) { return (TacVal){VAL_NONE, 0}; }
static TacVal vReg(int id) { return (TacVal){VAL_VREG, id}; }
static TacVal vImm(int n) { return (TacVal){VAL_IMM, n}; }

static int newVreg(IrFunc *f, const char *name, int slotWord,
                   int isParam, int paramIndex, int isResult) {
  if (f->vregCount == f->vregCap) {
    f->vregCap = f->vregCap ? f->vregCap * 2 : 32;
    f->vregs = xrealloc(f->vregs, f->vregCap * sizeof(VregInfo));
  }
  int id = f->vregCount++;
  VregInfo *v = &f->vregs[id];
  memset(v, 0, sizeof(*v));
  v->id = id;
  if (name && name[0]) strncpy(v->name, name, MAX_IDENT_LEN);
  v->slotWord = slotWord;
  v->isParam = isParam;
  v->paramIndex = paramIndex;
  v->isResult = isResult;
  v->isVar = (slotWord >= 0);
  v->spillSlot = -1;
  return id;
}

static int newTemp(IrFunc *f) {
  return newVreg(f, "", -1, 0, -1, 0);
}

static int newLabel(IrFunc *f) {
  return f->labelCount++;
}

static Tac *addTac(IrFunc *f, Tac t) {
  if (f->codeCount == f->codeCap) {
    f->codeCap = f->codeCap ? f->codeCap * 2 : 64;
    f->code = xrealloc(f->code, f->codeCap * sizeof(Tac));
  }
  f->code[f->codeCount] = t;
  return &f->code[f->codeCount++];
}

static void emitLabel(IrFunc *f, int lbl) {
  Tac t = {0};
  t.kind = TAC_LABEL;
  t.dst = -1;
  t.label = lbl;
  addTac(f, t);
}

static void emitConst(IrFunc *f, int dst, int val) {
  Tac t = {0};
  t.kind = TAC_CONST;
  t.dst = dst;
  t.a = vImm(val);
  addTac(f, t);
}

static void emitMov(IrFunc *f, int dst, TacVal src) {
  if (src.kind == VAL_IMM) { emitConst(f, dst, src.val); return; }
  if (src.kind == VAL_VREG && src.val == dst) return;
  Tac t = {0};
  t.kind = TAC_MOV;
  t.dst = dst;
  t.a = src;
  addTac(f, t);
}

static void emitBin(IrFunc *f, TokenType op, int dst, TacVal a, TacVal b) {
  Tac t = {0};
  t.kind = TAC_BIN;
  t.op = op;
  t.dst = dst;
  t.a = a;
  t.b = b;
  addTac(f, t);
}

static void emitJmp(IrFunc *f, int lbl) {
  Tac t = {0};
  t.kind = TAC_JMP;
  t.dst = -1;
  t.label = lbl;
  addTac(f, t);
}

static void emitBr(IrFunc *f, TokenType op, TacVal a, TacVal b, int lbl) {
  Tac t = {0};
  t.kind = TAC_BR;
  t.dst = -1;
  t.op = op;
  t.a = a;
  t.b = b;
  t.label = lbl;
  addTac(f, t);
}

static int foldBin(TokenType op, int a, int b) {
  if (op == SB_PLUS) return (int32_t)((uint32_t)a + (uint32_t)b);
  if (op == SB_MINUS) return (int32_t)((uint32_t)a - (uint32_t)b);
  if (op == SB_TIMES) return (int32_t)((uint32_t)a * (uint32_t)b);
  return (int32_t)((int64_t)a / b);
}

static int evalRel(TokenType op, int a, int b) {
  switch (op) {
    case SB_EQ: return a == b;
    case SB_NEQ: return a != b;
    case SB_LT: return a < b;
    case SB_LE: return a <= b;
    case SB_GT: return a > b;
    case SB_GE: return a >= b;
    default: return 0;
  }
}

static TokenType invertRel(TokenType op) {
  switch (op) {
    case SB_EQ: return SB_NEQ;
    case SB_NEQ: return SB_EQ;
    case SB_LT: return SB_GE;
    case SB_LE: return SB_GT;
    case SB_GT: return SB_LE;
    case SB_GE: return SB_LT;
    default: return op;
  }
}

/* Check if designator refers directly to a promoted local scalar vreg */
static int directVreg(const IrFunc *f, const AstDesignator *d) {
  if (d->levels == 0 && !d->isRef && d->indexCount == 0 &&
      d->word >= 0 && d->word < f->frameWords) {
    return f->slotToVreg[d->word];
  }
  return -1;
}

static TacVal lowerExpr(IrFunc *f, const AstExpr *e, int target);

/* Compute the runtime address of a designator (for VAR args or array indexing) */
static int lowerAddress(IrFunc *f, const AstDesignator *d) {
  int ptr;
  if (d->isRef) {
    /* A VAR parameter holds a pointer; read that pointer value */
    int pv = (d->levels == 0 && d->word < f->frameWords) ? f->slotToVreg[d->word] : -1;
    if (pv >= 0 && d->indexCount == 0) return pv;
    ptr = newTemp(f);
    if (pv >= 0) {
      emitMov(f, ptr, vReg(pv));
    } else {
      Tac t = {0};
      t.kind = TAC_LOAD_SLOT;
      t.dst = ptr;
      t.levels = d->levels;
      t.offset = 4 * d->word;
      addTac(f, t);
    }
  } else {
    ptr = newTemp(f);
    Tac t = {0};
    t.kind = TAC_ADDR;
    t.dst = ptr;
    t.levels = d->levels;
    t.offset = 4 * d->word;
    addTac(f, t);
  }

  for (int i = 0; i < d->indexCount; ++i) {
    TacVal idx = lowerExpr(f, d->indices[i], -1);
    int stride = d->strides[i];
    TacVal disp;
    if (idx.kind == VAL_IMM) {
      disp = vImm(foldBin(SB_TIMES, idx.val, stride));
    } else {
      int dt = newTemp(f);
      emitBin(f, SB_TIMES, dt, idx, vImm(stride));
      disp = vReg(dt);
    }
    if (!(disp.kind == VAL_IMM && disp.val == 0)) {
      int next = newTemp(f);
      emitBin(f, SB_PLUS, next, vReg(ptr), disp);
      ptr = next;
    }
  }
  return ptr;
}

static TacVal lowerLoadDesig(IrFunc *f, const AstDesignator *d, int target) {
  int dv = directVreg(f, d);
  if (dv >= 0) {
    if (target >= 0 && target != dv) {
      emitMov(f, target, vReg(dv));
      return vReg(target);
    }
    return vReg(dv);
  }
  int dst = target >= 0 ? target : newTemp(f);
  if (!d->isRef && d->indexCount == 0) {
    Tac t = {0};
    t.kind = TAC_LOAD_SLOT;
    t.dst = dst;
    t.levels = d->levels;
    t.offset = 4 * d->word;
    addTac(f, t);
  } else {
    int ptr = lowerAddress(f, d);
    Tac t = {0};
    t.kind = TAC_LOAD_IND;
    t.dst = dst;
    t.a = vReg(ptr);
    addTac(f, t);
  }
  return vReg(dst);
}

static void lowerStoreDesig(IrFunc *f, const AstDesignator *d, TacVal val) {
  int dv = directVreg(f, d);
  if (dv >= 0) {
    emitMov(f, dv, val);
    return;
  }
  if (!d->isRef && d->indexCount == 0) {
    Tac t = {0};
    t.kind = TAC_STORE_SLOT;
    t.dst = -1;
    t.levels = d->levels;
    t.offset = 4 * d->word;
    t.a = val;
    addTac(f, t);
  } else {
    int ptr = lowerAddress(f, d);
    Tac t = {0};
    t.kind = TAC_STORE_IND;
    t.dst = -1;
    t.a = vReg(ptr);
    t.b = val;
    addTac(f, t);
  }
}

static TacVal lowerExpr(IrFunc *f, const AstExpr *e, int target) {
  switch (e->kind) {
    case EX_INT:
    case EX_CHAR:
      if (target >= 0) {
        emitConst(f, target, e->u.intVal);
        return vReg(target);
      }
      return vImm(e->u.intVal);

    case EX_VAR:
      return lowerLoadDesig(f, &e->u.var, target);

    case EX_UNARY: {
      TacVal x = lowerExpr(f, e->u.unary.operand, -1);
      if (e->u.unary.op == SB_MINUS) {
        if (x.kind == VAL_IMM) {
          int folded = foldBin(SB_MINUS, 0, x.val);
          if (target >= 0) { emitConst(f, target, folded); return vReg(target); }
          return vImm(folded);
        }
        int dst = target >= 0 ? target : newTemp(f);
        emitBin(f, SB_MINUS, dst, vImm(0), x);
        return vReg(dst);
      }
      if (target >= 0) { emitMov(f, target, x); return vReg(target); }
      return x;
    }

    case EX_BINARY: {
      TacVal a = lowerExpr(f, e->u.binary.left, -1);
      TacVal b = lowerExpr(f, e->u.binary.right, -1);
      if (a.kind == VAL_IMM && b.kind == VAL_IMM &&
          (e->u.binary.op != SB_SLASH || b.val != 0)) {
        int folded = foldBin(e->u.binary.op, a.val, b.val);
        if (target >= 0) { emitConst(f, target, folded); return vReg(target); }
        return vImm(folded);
      }
      int dst = target >= 0 ? target : newTemp(f);
      emitBin(f, e->u.binary.op, dst, a, b);
      return vReg(dst);
    }

    case EX_CALL: {
      int dst = target >= 0 ? target : newTemp(f);
      if (e->u.call.builtin == 1 || e->u.call.builtin == 2) {
        f->hasSyscalls = 1;
        Tac t = {0};
        t.kind = (e->u.call.builtin == 1) ? TAC_READI : TAC_READC;
        t.dst = dst;
        addTac(f, t);
        return vReg(dst);
      }
      f->hasCalls = 1;
      int argc = e->u.call.argc;
      TacVal *vals = argc ? xcalloc(argc, sizeof(TacVal)) : NULL;
      for (int i = 0; i < argc; ++i) {
        if (e->u.call.argByRef && e->u.call.argByRef[i]) {
          vals[i] = vReg(lowerAddress(f, &e->u.call.args[i]->u.var));
        } else {
          vals[i] = lowerExpr(f, e->u.call.args[i], -1);
        }
      }
      Tac t = {0};
      t.kind = TAC_CALL;
      t.dst = dst;
      t.calleeId = e->u.call.calleeId;
      t.levels = e->u.call.staticLevels;
      strncpy(t.calleeName, e->u.call.name, MAX_IDENT_LEN);
      t.args = vals;
      t.argc = argc;
      addTac(f, t);
      return vReg(dst);
    }
  }
  return vNone();
}

static void lowerCondFalse(IrFunc *f, const AstCond *c, int falseLbl) {
  TacVal a = lowerExpr(f, c->left, -1);
  TacVal b = lowerExpr(f, c->right, -1);
  if (a.kind == VAL_IMM && b.kind == VAL_IMM) {
    if (!evalRel(c->op, a.val, b.val)) emitJmp(f, falseLbl);
    return;
  }
  emitBr(f, invertRel(c->op), a, b, falseLbl);
}

static void lowerStmt(IrFunc *f, const AstStmt *s) {
  if (!s || s->kind == ST_EMPTY) return;
  switch (s->kind) {
    case ST_EMPTY: break;
    case ST_BLOCK:
      for (int i = 0; i < s->u.block.count; ++i)
        lowerStmt(f, s->u.block.items[i]);
      break;

    case ST_ASSIGN: {
      const AstDesignator *lhs = &s->u.assign.lhs;
      int dv = directVreg(f, lhs);
      if (dv >= 0) {
        lowerExpr(f, s->u.assign.rhs, dv);
      } else if (!lhs->isRef && lhs->indexCount == 0) {
        TacVal rhs = lowerExpr(f, s->u.assign.rhs, -1);
        lowerStoreDesig(f, lhs, rhs);
      } else {
        /* Evaluate LHS address BEFORE RHS, matching KPL stack VM order */
        int ptr = lowerAddress(f, lhs);
        TacVal rhs = lowerExpr(f, s->u.assign.rhs, -1);
        Tac t = {0};
        t.kind = TAC_STORE_IND;
        t.dst = -1;
        t.a = vReg(ptr);
        t.b = rhs;
        addTac(f, t);
      }
      break;
    }

    case ST_CALL: {
      if (s->u.call.builtin >= 3) {
        f->hasSyscalls = 1;
        Tac t = {0};
        t.dst = -1;
        if (s->u.call.builtin == 3) {
          t.kind = TAC_WRITEI;
          t.a = lowerExpr(f, s->u.call.args[0], -1);
        } else if (s->u.call.builtin == 4) {
          t.kind = TAC_WRITEC;
          t.a = lowerExpr(f, s->u.call.args[0], -1);
        } else {
          t.kind = TAC_WRITELN;
        }
        addTac(f, t);
        break;
      }
      f->hasCalls = 1;
      int argc = s->u.call.argc;
      TacVal *vals = argc ? xcalloc(argc, sizeof(TacVal)) : NULL;
      for (int i = 0; i < argc; ++i) {
        if (s->u.call.argByRef && s->u.call.argByRef[i]) {
          vals[i] = vReg(lowerAddress(f, &s->u.call.args[i]->u.var));
        } else {
          vals[i] = lowerExpr(f, s->u.call.args[i], -1);
        }
      }
      Tac t = {0};
      t.kind = TAC_CALL;
      t.dst = -1;
      t.calleeId = s->u.call.calleeId;
      t.levels = s->u.call.staticLevels;
      strncpy(t.calleeName, s->u.call.name, MAX_IDENT_LEN);
      t.args = vals;
      t.argc = argc;
      addTac(f, t);
      break;
    }

    case ST_IF: {
      int elseLbl = newLabel(f);
      lowerCondFalse(f, &s->u.ifStmt.cond, elseLbl);
      lowerStmt(f, s->u.ifStmt.thenBranch);
      if (s->u.ifStmt.elseBranch) {
        int endLbl = newLabel(f);
        emitJmp(f, endLbl);
        emitLabel(f, elseLbl);
        lowerStmt(f, s->u.ifStmt.elseBranch);
        emitLabel(f, endLbl);
      } else {
        emitLabel(f, elseLbl);
      }
      break;
    }

    case ST_WHILE: {
      int topLbl = newLabel(f);
      int endLbl = newLabel(f);
      emitLabel(f, topLbl);
      lowerCondFalse(f, &s->u.whileStmt.cond, endLbl);
      lowerStmt(f, s->u.whileStmt.body);
      emitJmp(f, topLbl);
      emitLabel(f, endLbl);
      break;
    }

    case ST_FOR: {
      const AstDesignator *v = &s->u.forStmt.var;
      int dv = directVreg(f, v);
      int ptr = -1;
      if (dv >= 0) {
        lowerExpr(f, s->u.forStmt.init, dv);
      } else if (!v->isRef && v->indexCount == 0) {
        TacVal initVal = lowerExpr(f, s->u.forStmt.init, -1);
        lowerStoreDesig(f, v, initVal);
      } else {
        ptr = lowerAddress(f, v);
        TacVal initVal = lowerExpr(f, s->u.forStmt.init, -1);
        Tac st = {0};
        st.kind = TAC_STORE_IND;
        st.dst = -1;
        st.a = vReg(ptr);
        st.b = initVal;
        addTac(f, st);
      }

      int topLbl = newLabel(f);
      int endLbl = newLabel(f);
      emitLabel(f, topLbl);

      TacVal cur;
      if (dv >= 0) {
        cur = vReg(dv);
      } else if (ptr >= 0) {
        int tmp = newTemp(f);
        Tac ld = {0};
        ld.kind = TAC_LOAD_IND;
        ld.dst = tmp;
        ld.a = vReg(ptr);
        addTac(f, ld);
        cur = vReg(tmp);
      } else {
        cur = lowerLoadDesig(f, v, -1);
      }

      TacVal lim = lowerExpr(f, s->u.forStmt.limit, -1);
      emitBr(f, SB_GT, cur, lim, endLbl);

      lowerStmt(f, s->u.forStmt.body);

      if (dv >= 0) {
        emitBin(f, SB_PLUS, dv, vReg(dv), vImm(1));
      } else if (ptr >= 0) {
        int tmp = newTemp(f);
        Tac ld = {0};
        ld.kind = TAC_LOAD_IND;
        ld.dst = tmp;
        ld.a = vReg(ptr);
        addTac(f, ld);
        int nxt = newTemp(f);
        emitBin(f, SB_PLUS, nxt, vReg(tmp), vImm(1));
        Tac st = {0};
        st.kind = TAC_STORE_IND;
        st.dst = -1;
        st.a = vReg(ptr);
        st.b = vReg(nxt);
        addTac(f, st);
      } else {
        TacVal c2 = lowerLoadDesig(f, v, -1);
        int nxt = newTemp(f);
        emitBin(f, SB_PLUS, nxt, c2, vImm(1));
        lowerStoreDesig(f, v, vReg(nxt));
      }

      emitJmp(f, topLbl);
      emitLabel(f, endLbl);
      break;
    }
  }
}

IrProgram *irBuild(const AstProgram *ast) {
  IrProgram *prog = xcalloc(1, sizeof(IrProgram));
  prog->count = ast->count;
  prog->funcs = xcalloc(ast->count, sizeof(IrFunc));

  for (int i = 0; i < ast->count; ++i) {
    const AstRoutine *r = &ast->routines[i];
    IrFunc *f = &prog->funcs[i];
    f->id = r->id;
    strncpy(f->name, r->name, MAX_IDENT_LEN);
    f->isFunction = r->isFunction;
    f->depth = r->depth;
    f->parentId = r->parentId;
    f->frameWords = r->frameWords;
    f->argc = r->argc;
    f->usesOuter = r->usesOuter;
    f->slotToVreg = xcalloc(r->frameWords, sizeof(int));
    f->slotInMemory = xcalloc(r->frameWords, 1);
    f->paramWord = r->argc ? xcalloc(r->argc, sizeof(int)) : NULL;

    for (int w = 0; w < r->frameWords; ++w) {
      f->slotToVreg[w] = -1;
      if (!r->slots) continue;
      const AstSlot *sl = &r->slots[w];
      if (sl->isParam && sl->paramIndex < r->argc)
        f->paramWord[sl->paramIndex] = w;
      if (!sl->exists) continue;
      if (sl->inMemory) {
        f->slotInMemory[w] = 1;
        f->hasInMemory = 1;
      } else if (sl->uses > 0) {
        f->slotToVreg[w] = newVreg(f, sl->name, w, sl->isParam,
                                   sl->paramIndex, (w == 0 && r->isFunction));
      }
    }

    lowerStmt(f, r->body);

    /* Emit function return */
    if (f->isFunction) {
      Tac ret = {0};
      ret.kind = TAC_RET;
      ret.dst = -1;
      if (f->slotInMemory[0]) {
        int rv = newTemp(f);
        Tac ld = {0};
        ld.kind = TAC_LOAD_SLOT;
        ld.dst = rv;
        ld.levels = 0;
        ld.offset = 0;
        addTac(f, ld);
        ret.a = vReg(rv);
      } else if (f->slotToVreg[0] >= 0) {
        ret.a = vReg(f->slotToVreg[0]);
      } else {
        ret.a = vImm(0);
      }
      addTac(f, ret);
    } else if (f->id != 0) {
      Tac ret = {0};
      ret.kind = TAC_RET;
      ret.dst = -1;
      ret.a = vNone();
      addTac(f, ret);
    }
  }
  return prog;
}

/* ---------------- TAC Pretty-Printer (-ir) ---------------- */

static const char *opText(TokenType op) {
  switch (op) {
    case SB_PLUS: return "+";
    case SB_MINUS: return "-";
    case SB_TIMES: return "*";
    case SB_SLASH: return "/";
    case SB_EQ: return "==";
    case SB_NEQ: return "!=";
    case SB_LT: return "<";
    case SB_LE: return "<=";
    case SB_GT: return ">";
    case SB_GE: return ">=";
    default: return "?";
  }
}

static void printVregName(const IrFunc *f, int id, FILE *out) {
  if (id < 0 || id >= f->vregCount) { fputs("?", out); return; }
  if (f->vregs[id].name[0]) fprintf(out, "v%d.%s", id, f->vregs[id].name);
  else fprintf(out, "v%d", id);
}

static void printVal(const IrFunc *f, TacVal v, FILE *out) {
  if (v.kind == VAL_VREG) printVregName(f, v.val, out);
  else if (v.kind == VAL_IMM) fprintf(out, "%d", v.val);
}

void irPrint(const IrProgram *prog, FILE *out) {
  fprintf(out, "=== Three-Address Code (IR) ===\n");
  for (int k = 0; k < prog->count; ++k) {
    const IrFunc *f = &prog->funcs[k];
    if (!f->reachable) continue;
    fprintf(out, "\n%s %s", f->id == 0 ? "program" : (f->isFunction ? "func" : "proc"),
            f->id == 0 ? "main" : f->name);
    fputs("(", out);
    int first = 1;
    for (int i = 0; i < f->vregCount; ++i) {
      if (f->vregs[i].isParam) {
        if (!first) fputs(", ", out);
        printVregName(f, i, out);
        first = 0;
      }
    }
    fprintf(out, "):\n");
    for (int i = 0; i < f->codeCount; ++i) {
      const Tac *t = &f->code[i];
      if (t->kind == TAC_LABEL) {
        fprintf(out, "L%d:\n", t->label);
        continue;
      }
      fprintf(out, "  [%2d] ", i);
      switch (t->kind) {
        case TAC_LABEL: break;
        case TAC_CONST:
          printVregName(f, t->dst, out); fprintf(out, " := %d\n", t->a.val);
          break;
        case TAC_MOV:
          printVregName(f, t->dst, out); fputs(" := ", out);
          printVal(f, t->a, out); fputc('\n', out);
          break;
        case TAC_BIN:
          printVregName(f, t->dst, out); fputs(" := ", out);
          printVal(f, t->a, out); fprintf(out, " %s ", opText(t->op));
          printVal(f, t->b, out); fputc('\n', out);
          break;
        case TAC_ADDR:
          printVregName(f, t->dst, out);
          fprintf(out, " := &slot(%d, %d)\n", t->levels, t->offset);
          break;
        case TAC_LOAD_SLOT:
          printVregName(f, t->dst, out);
          fprintf(out, " := slot(%d, %d)\n", t->levels, t->offset);
          break;
        case TAC_STORE_SLOT:
          fprintf(out, "slot(%d, %d) := ", t->levels, t->offset);
          printVal(f, t->a, out); fputc('\n', out);
          break;
        case TAC_LOAD_IND:
          printVregName(f, t->dst, out); fputs(" := *", out);
          printVal(f, t->a, out); fputc('\n', out);
          break;
        case TAC_STORE_IND:
          fputc('*', out); printVal(f, t->a, out); fputs(" := ", out);
          printVal(f, t->b, out); fputc('\n', out);
          break;
        case TAC_JMP:
          fprintf(out, "goto L%d\n", t->label);
          break;
        case TAC_BR:
          fputs("if ", out); printVal(f, t->a, out);
          fprintf(out, " %s ", opText(t->op)); printVal(f, t->b, out);
          fprintf(out, " goto L%d\n", t->label);
          break;
        case TAC_CALL:
          if (t->dst >= 0) { printVregName(f, t->dst, out); fputs(" := ", out); }
          fprintf(out, "call %s(", t->calleeName);
          for (int j = 0; j < t->argc; ++j) {
            if (j) fputs(", ", out);
            printVal(f, t->args[j], out);
          }
          if (t->levels >= 0) fprintf(out, ") [link %d]\n", t->levels);
          else fputs(")\n", out);
          break;
        case TAC_READI:
          printVregName(f, t->dst, out); fputs(" := READI\n", out);
          break;
        case TAC_READC:
          printVregName(f, t->dst, out); fputs(" := READC\n", out);
          break;
        case TAC_WRITEI:
          fputs("WRITEI ", out); printVal(f, t->a, out); fputc('\n', out);
          break;
        case TAC_WRITEC:
          fputs("WRITEC ", out); printVal(f, t->a, out); fputc('\n', out);
          break;
        case TAC_WRITELN:
          fputs("WRITELN\n", out);
          break;
        case TAC_RET:
          fputs("return", out);
          if (t->a.kind != VAL_NONE) { fputc(' ', out); printVal(f, t->a, out); }
          fputc('\n', out);
          break;
      }
    }
    fprintf(out, "  -- Registers:");
    for (int i = 0; i < f->vregCount; ++i) {
      fputc(' ', out);
      printVregName(f, i, out);
      if (f->vregs[i].physReg) fprintf(out, "->%s", f->vregs[i].physReg);
      else fprintf(out, "->spill[%d]", f->vregs[i].spillSlot);
    }
    fprintf(out, " (frame=%dB)\n", f->frameBytes);
  }
}
