#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "ast.h"

AstProgram astProgram;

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

void astReset(void) {
  astProgram.routines = NULL;
  astProgram.count = 0;
  astProgram.capacity = 0;
}

int astNewRoutine(const char *name, int isFunction, int depth, int parentId) {
  if (astProgram.count == astProgram.capacity) {
    astProgram.capacity = astProgram.capacity ? astProgram.capacity * 2 : 16;
    astProgram.routines = xrealloc(astProgram.routines,
                                   astProgram.capacity * sizeof(AstRoutine));
  }
  int id = astProgram.count++;
  AstRoutine *r = &astProgram.routines[id];
  memset(r, 0, sizeof(*r));
  r->id = id;
  strncpy(r->name, name, MAX_IDENT_LEN);
  r->name[MAX_IDENT_LEN] = '\0';
  r->isFunction = isFunction;
  r->depth = depth;
  r->parentId = parentId;
  return id;
}

void astSetupRoutine(int id, Scope *scope) {
  AstRoutine *r = &astProgram.routines[id];
  if (r->slots) return;
  r->frameWords = scope->frameSize;
  r->slots = xcalloc(r->frameWords, sizeof(AstSlot));

  if (r->isFunction) {
    r->slots[0].exists = 1;
    strncpy(r->slots[0].name, r->name, MAX_IDENT_LEN);
  }

  Object *owner = scope->owner;
  ObjectNode *params = NULL;
  if (owner->kind == OBJ_FUNCTION) {
    params = owner->funcAttrs->paramList;
    r->argc = owner->funcAttrs->paramCount;
  } else if (owner->kind == OBJ_PROCEDURE) {
    params = owner->procAttrs->paramList;
    r->argc = owner->procAttrs->paramCount;
  }
  int idx = 0;
  for (ObjectNode *n = params; n; n = n->next, ++idx) {
    Object *p = n->object;
    int w = p->paramAttrs->localOffset;
    if (w >= 0 && w < r->frameWords) {
      r->slots[w].exists = 1;
      r->slots[w].isParam = 1;
      r->slots[w].paramIndex = idx;
      r->slots[w].isRef = (p->paramAttrs->kind == PARAM_REFERENCE);
      strncpy(r->slots[w].name, p->name, MAX_IDENT_LEN);
    }
  }

  for (ObjectNode *n = scope->objList; n; n = n->next) {
    Object *o = n->object;
    if (o->kind == OBJ_VARIABLE) {
      int w = o->varAttrs->localOffset;
      if (w >= 0 && w < r->frameWords) {
        r->slots[w].exists = 1;
        r->slots[w].isArray = (o->varAttrs->type->typeClass == TP_ARRAY);
        if (r->slots[w].isArray) r->slots[w].inMemory = 1;
        strncpy(r->slots[w].name, o->name, MAX_IDENT_LEN);
      }
    }
  }
}

void astSetBody(int id, AstStmt *body) {
  astProgram.routines[id].body = body;
}

void astMarkAccess(int currentId, int ownerId, int word, int levels,
                   int byReference, int isRefParam, int isArray) {
  AstRoutine *own = &astProgram.routines[ownerId];
  if (!own->slots || word < 0 || word >= own->frameWords) return;
  own->slots[word].uses++;
  int hop = currentId;
  for (int k = 0; k < levels && hop > 0; ++k) {
    astProgram.routines[hop].usesOuter = 1;
    hop = astProgram.routines[hop].parentId;
  }
  if (levels > 0 || (byReference && !isRefParam) || isArray) {
    own->slots[word].inMemory = 1;
  }
}

AstExpr *astInt(Type *type, int val) {
  AstExpr *e = xcalloc(1, sizeof(AstExpr));
  e->kind = EX_INT;
  e->type = type;
  e->u.intVal = val;
  return e;
}

AstExpr *astChar(Type *type, int val) {
  AstExpr *e = xcalloc(1, sizeof(AstExpr));
  e->kind = EX_CHAR;
  e->type = type;
  e->u.intVal = val;
  return e;
}

AstExpr *astVar(AstDesignator d) {
  AstExpr *e = xcalloc(1, sizeof(AstExpr));
  e->kind = EX_VAR;
  e->type = d.elemType;
  e->u.var = d;
  return e;
}

AstExpr *astUnary(TokenType op, AstExpr *operand, Type *type) {
  AstExpr *e = xcalloc(1, sizeof(AstExpr));
  e->kind = EX_UNARY;
  e->type = type;
  e->u.unary.op = op;
  e->u.unary.operand = operand;
  return e;
}

AstExpr *astBinary(TokenType op, AstExpr *left, AstExpr *right, Type *type) {
  AstExpr *e = xcalloc(1, sizeof(AstExpr));
  e->kind = EX_BINARY;
  e->type = type;
  e->u.binary.op = op;
  e->u.binary.left = left;
  e->u.binary.right = right;
  return e;
}

AstExpr *astFuncCall(int calleeId, int builtin, int staticLevels,
                     const char *name, Type *retType,
                     AstExpr **args, int *argByRef, int argc) {
  AstExpr *e = xcalloc(1, sizeof(AstExpr));
  e->kind = EX_CALL;
  e->type = retType;
  e->u.call.calleeId = calleeId;
  e->u.call.builtin = builtin;
  e->u.call.staticLevels = staticLevels;
  strncpy(e->u.call.name, name, MAX_IDENT_LEN);
  e->u.call.args = args;
  e->u.call.argByRef = argByRef;
  e->u.call.argc = argc;
  return e;
}

AstStmt *astEmpty(void) {
  AstStmt *s = xcalloc(1, sizeof(AstStmt));
  s->kind = ST_EMPTY;
  return s;
}

AstStmt *astBlock(AstStmt **items, int count) {
  AstStmt *s = xcalloc(1, sizeof(AstStmt));
  s->kind = ST_BLOCK;
  s->u.block.items = items;
  s->u.block.count = count;
  return s;
}

AstStmt *astAssign(AstDesignator lhs, AstExpr *rhs) {
  AstStmt *s = xcalloc(1, sizeof(AstStmt));
  s->kind = ST_ASSIGN;
  s->u.assign.lhs = lhs;
  s->u.assign.rhs = rhs;
  return s;
}

AstStmt *astProcCall(int calleeId, int builtin, int staticLevels,
                     const char *name, AstExpr **args, int *argByRef, int argc) {
  AstStmt *s = xcalloc(1, sizeof(AstStmt));
  s->kind = ST_CALL;
  s->u.call.calleeId = calleeId;
  s->u.call.builtin = builtin;
  s->u.call.staticLevels = staticLevels;
  strncpy(s->u.call.name, name, MAX_IDENT_LEN);
  s->u.call.args = args;
  s->u.call.argByRef = argByRef;
  s->u.call.argc = argc;
  return s;
}

AstStmt *astIf(AstCond cond, AstStmt *thenBranch, AstStmt *elseBranch) {
  AstStmt *s = xcalloc(1, sizeof(AstStmt));
  s->kind = ST_IF;
  s->u.ifStmt.cond = cond;
  s->u.ifStmt.thenBranch = thenBranch;
  s->u.ifStmt.elseBranch = elseBranch;
  return s;
}

AstStmt *astWhile(AstCond cond, AstStmt *body) {
  AstStmt *s = xcalloc(1, sizeof(AstStmt));
  s->kind = ST_WHILE;
  s->u.whileStmt.cond = cond;
  s->u.whileStmt.body = body;
  return s;
}

AstStmt *astFor(AstDesignator var, AstExpr *init, AstExpr *limit, AstStmt *body) {
  AstStmt *s = xcalloc(1, sizeof(AstStmt));
  s->kind = ST_FOR;
  s->u.forStmt.var = var;
  s->u.forStmt.init = init;
  s->u.forStmt.limit = limit;
  s->u.forStmt.body = body;
  return s;
}

/* ---------------- AST Pretty-Printer (-ast) ---------------- */

static void indent(FILE *out, int d) {
  for (int i = 0; i < d; ++i) fputs("  ", out);
}

static const char *opStr(TokenType op) {
  switch (op) {
    case SB_PLUS: return "+";
    case SB_MINUS: return "-";
    case SB_TIMES: return "*";
    case SB_SLASH: return "/";
    case SB_EQ: return "=";
    case SB_NEQ: return "!=";
    case SB_LT: return "<";
    case SB_LE: return "<=";
    case SB_GT: return ">";
    case SB_GE: return ">=";
    default: return "?";
  }
}

static void printExpr(const AstExpr *e, FILE *out, int d);

static void printDesig(const AstDesignator *v, FILE *out, int d) {
  indent(out, d);
  fprintf(out, "Var(%s, word=%d%s%s)\n", v->name, v->word,
          v->isRef ? ", ref" : "", v->levels ? ", outer" : "");
  for (int i = 0; i < v->indexCount; ++i) {
    indent(out, d + 1);
    fprintf(out, "Index[%d]:\n", i);
    printExpr(v->indices[i], out, d + 2);
  }
}

static void printExpr(const AstExpr *e, FILE *out, int d) {
  if (!e) return;
  switch (e->kind) {
    case EX_INT:
      indent(out, d); fprintf(out, "Int(%d)\n", e->u.intVal);
      break;
    case EX_CHAR:
      indent(out, d); fprintf(out, "Char('%c')\n", e->u.intVal);
      break;
    case EX_VAR:
      printDesig(&e->u.var, out, d);
      break;
    case EX_UNARY:
      indent(out, d); fprintf(out, "Unary(%s)\n", opStr(e->u.unary.op));
      printExpr(e->u.unary.operand, out, d + 1);
      break;
    case EX_BINARY:
      indent(out, d); fprintf(out, "Binary(%s)\n", opStr(e->u.binary.op));
      printExpr(e->u.binary.left, out, d + 1);
      printExpr(e->u.binary.right, out, d + 1);
      break;
    case EX_CALL:
      indent(out, d); fprintf(out, "Call(%s)\n", e->u.call.name);
      for (int i = 0; i < e->u.call.argc; ++i) {
        if (e->u.call.argByRef && e->u.call.argByRef[i]) {
          indent(out, d + 1); fprintf(out, "ByRef:\n");
          printExpr(e->u.call.args[i], out, d + 2);
        } else {
          printExpr(e->u.call.args[i], out, d + 1);
        }
      }
      break;
  }
}

static void printStmt(const AstStmt *s, FILE *out, int d) {
  if (!s || s->kind == ST_EMPTY) return;
  switch (s->kind) {
    case ST_EMPTY: break;
    case ST_BLOCK:
      indent(out, d); fprintf(out, "Block\n");
      for (int i = 0; i < s->u.block.count; ++i)
        printStmt(s->u.block.items[i], out, d + 1);
      break;
    case ST_ASSIGN:
      indent(out, d); fprintf(out, "Assign\n");
      printDesig(&s->u.assign.lhs, out, d + 1);
      printExpr(s->u.assign.rhs, out, d + 1);
      break;
    case ST_CALL:
      indent(out, d); fprintf(out, "CallStmt(%s)\n", s->u.call.name);
      for (int i = 0; i < s->u.call.argc; ++i)
        printExpr(s->u.call.args[i], out, d + 1);
      break;
    case ST_IF:
      indent(out, d); fprintf(out, "If(%s)\n", opStr(s->u.ifStmt.cond.op));
      printExpr(s->u.ifStmt.cond.left, out, d + 1);
      printExpr(s->u.ifStmt.cond.right, out, d + 1);
      indent(out, d); fprintf(out, "Then:\n");
      printStmt(s->u.ifStmt.thenBranch, out, d + 1);
      if (s->u.ifStmt.elseBranch) {
        indent(out, d); fprintf(out, "Else:\n");
        printStmt(s->u.ifStmt.elseBranch, out, d + 1);
      }
      break;
    case ST_WHILE:
      indent(out, d); fprintf(out, "While(%s)\n", opStr(s->u.whileStmt.cond.op));
      printExpr(s->u.whileStmt.cond.left, out, d + 1);
      printExpr(s->u.whileStmt.cond.right, out, d + 1);
      printStmt(s->u.whileStmt.body, out, d + 1);
      break;
    case ST_FOR:
      indent(out, d); fprintf(out, "For(%s)\n", s->u.forStmt.var.name);
      indent(out, d + 1); fprintf(out, "Init:\n");
      printExpr(s->u.forStmt.init, out, d + 2);
      indent(out, d + 1); fprintf(out, "Limit:\n");
      printExpr(s->u.forStmt.limit, out, d + 2);
      indent(out, d + 1); fprintf(out, "Body:\n");
      printStmt(s->u.forStmt.body, out, d + 2);
      break;
  }
}

void astPrint(const AstProgram *prog, FILE *out) {
  fprintf(out, "=== AST (%d routine%s) ===\n", prog->count, prog->count == 1 ? "" : "s");
  for (int i = 0; i < prog->count; ++i) {
    const AstRoutine *r = &prog->routines[i];
    fprintf(out, "%s %s (id=%d, depth=%d, words=%d)\n",
            r->id == 0 ? "Program" : (r->isFunction ? "Function" : "Procedure"),
            r->name, r->id, r->depth, r->frameWords);
    printStmt(r->body, out, 1);
  }
}
