#ifndef KPL_IR_H
#define KPL_IR_H

#include <stdio.h>
#include "ast.h"

typedef enum {
  VAL_NONE,
  VAL_VREG,
  VAL_IMM
} ValKind;

typedef struct {
  ValKind kind;
  int val; /* vreg id for VAL_VREG, integer constant for VAL_IMM */
} TacVal;

typedef enum {
  TAC_LABEL,
  TAC_CONST,
  TAC_MOV,
  TAC_BIN,
  TAC_ADDR,
  TAC_LOAD_SLOT,
  TAC_STORE_SLOT,
  TAC_LOAD_IND,
  TAC_STORE_IND,
  TAC_JMP,
  TAC_BR,
  TAC_CALL,
  TAC_READI,
  TAC_READC,
  TAC_WRITEI,
  TAC_WRITEC,
  TAC_WRITELN,
  TAC_RET
} TacOp;

typedef struct {
  TacOp kind;
  int dst;           /* destination vreg id, or -1 if none */
  TacVal a;
  TacVal b;
  TokenType op;      /* arithmetic or comparison op */
  int label;         /* target or defined label id */
  int levels;        /* static link hops (slot access or call) */
  int offset;        /* byte offset in frame for slot access */
  int calleeId;      /* routine id for TAC_CALL */
  char calleeName[MAX_IDENT_LEN + 1];
  TacVal *args;
  int argc;
} Tac;

typedef struct {
  int id;
  char name[MAX_IDENT_LEN + 1]; /* empty for anonymous temp */
  int slotWord;                 /* >= 0 if promoted var/param/result, -1 if temp */
  int isParam;
  int paramIndex;
  int isResult;
  int isVar;
  int uses;                     /* total reads + writes in TAC */
  int crossesCall;
  int crossesSyscall;
  const char *physReg;          /* assigned RV32 register, or NULL if spilled */
  int spillSlot;                /* >= 0 if spilled to frame, -1 otherwise */
} VregInfo;

typedef struct {
  int id;
  char name[MAX_IDENT_LEN + 1];
  int isFunction;
  int depth;
  int parentId;
  int frameWords;
  int argc;
  int reachable;
  int usesOuter;
  int needsStaticLink;
  int hasCalls;
  int hasSyscalls;
  int hasInMemory;
  int framed;
  int frameBytes;
  int spillCount;
  int savedCount;
  const char *savedList[11];

  int *slotToVreg;     /* size frameWords, -1 if inMemory or unused */
  unsigned char *slotInMemory; /* size frameWords */
  int *paramWord;      /* size argc: word offset of each param */

  VregInfo *vregs;
  int vregCount;
  int vregCap;

  Tac *code;
  int codeCount;
  int codeCap;
  int labelCount;
} IrFunc;

typedef struct {
  IrFunc *funcs;
  int count;
} IrProgram;

IrProgram *irBuild(const AstProgram *ast);
void irPrint(const IrProgram *prog, FILE *out);

#endif
