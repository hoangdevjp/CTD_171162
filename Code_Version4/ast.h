#ifndef KPL_AST_H
#define KPL_AST_H

#include <stdio.h>
#include "symtab.h"

typedef enum {
  EX_INT,
  EX_CHAR,
  EX_VAR,
  EX_UNARY,
  EX_BINARY,
  EX_CALL
} ExprKind;

typedef enum {
  ST_EMPTY,
  ST_BLOCK,
  ST_ASSIGN,
  ST_CALL,
  ST_IF,
  ST_WHILE,
  ST_FOR
} StmtKind;

typedef struct AstExpr AstExpr;
typedef struct AstStmt AstStmt;
typedef struct AstRoutine AstRoutine;

typedef struct {
  int ownerId;
  int word;
  int levels;
  int isRef;
  int isArray;
  char name[MAX_IDENT_LEN + 1];
  Type *baseType;
  Type *elemType;
  AstExpr **indices;
  int *strides;   /* element size in bytes for each index dimension */
  int indexCount;
} AstDesignator;

struct AstExpr {
  ExprKind kind;
  Type *type;
  union {
    int intVal;
    AstDesignator var;
    struct {
      TokenType op;
      AstExpr *operand;
    } unary;
    struct {
      TokenType op;
      AstExpr *left;
      AstExpr *right;
    } binary;
    struct {
      int calleeId;     /* >= 0 for user func, < 0 for builtin */
      int builtin;      /* 0=user, 1=READI, 2=READC */
      int staticLevels; /* hops from caller to callee's parent */
      char name[MAX_IDENT_LEN + 1];
      AstExpr **args;
      int *argByRef;    /* 1 if arg is passed by VAR reference */
      int argc;
    } call;
  } u;
};

typedef struct {
  TokenType op;
  AstExpr *left;
  AstExpr *right;
} AstCond;

struct AstStmt {
  StmtKind kind;
  union {
    struct {
      AstStmt **items;
      int count;
    } block;
    struct {
      AstDesignator lhs;
      AstExpr *rhs;
    } assign;
    struct {
      int calleeId;
      int builtin;      /* 0=user, 3=WRITEI, 4=WRITEC, 5=WRITELN */
      int staticLevels;
      char name[MAX_IDENT_LEN + 1];
      AstExpr **args;
      int *argByRef;
      int argc;
    } call;
    struct {
      AstCond cond;
      AstStmt *thenBranch;
      AstStmt *elseBranch;
    } ifStmt;
    struct {
      AstCond cond;
      AstStmt *body;
    } whileStmt;
    struct {
      AstDesignator var;
      AstExpr *init;
      AstExpr *limit;
      AstStmt *body;
    } forStmt;
  } u;
};

typedef struct {
  char name[MAX_IDENT_LEN + 1];
  int exists;
  int isParam;
  int paramIndex;
  int isRef;
  int isArray;
  int inMemory;
  int uses;
} AstSlot;

struct AstRoutine {
  int id;
  char name[MAX_IDENT_LEN + 1];
  int isFunction;
  int depth;
  int parentId;
  int frameWords;
  int argc;
  int usesOuter;
  AstSlot *slots;
  AstStmt *body;
};

typedef struct {
  AstRoutine *routines;
  int count;
  int capacity;
} AstProgram;

extern AstProgram astProgram;

void astReset(void);
int astNewRoutine(const char *name, int isFunction, int depth, int parentId);
void astSetupRoutine(int id, Scope *scope);
void astSetBody(int id, AstStmt *body);
void astMarkAccess(int currentId, int ownerId, int word, int levels,
                   int byReference, int isRefParam, int isArray);

AstExpr *astInt(Type *type, int val);
AstExpr *astChar(Type *type, int val);
AstExpr *astVar(AstDesignator d);
AstExpr *astUnary(TokenType op, AstExpr *operand, Type *type);
AstExpr *astBinary(TokenType op, AstExpr *left, AstExpr *right, Type *type);
AstExpr *astFuncCall(int calleeId, int builtin, int staticLevels,
                     const char *name, Type *retType,
                     AstExpr **args, int *argByRef, int argc);

AstStmt *astEmpty(void);
AstStmt *astBlock(AstStmt **items, int count);
AstStmt *astAssign(AstDesignator lhs, AstExpr *rhs);
AstStmt *astProcCall(int calleeId, int builtin, int staticLevels,
                     const char *name, AstExpr **args, int *argByRef, int argc);
AstStmt *astIf(AstCond cond, AstStmt *thenBranch, AstStmt *elseBranch);
AstStmt *astWhile(AstCond cond, AstStmt *body);
AstStmt *astFor(AstDesignator var, AstExpr *init, AstExpr *limit, AstStmt *body);

void astPrint(const AstProgram *prog, FILE *out);

#endif
