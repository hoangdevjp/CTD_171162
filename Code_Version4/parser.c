/* 
 * @copyright (c) 2008, Hedspi, Hanoi University of Technology
 * @author Huu-Duc Nguyen
 * @version 1.0
 *
 * V4: Parser constructs an Abstract Syntax Tree (AST) while preserving
 * all original KPL syntax and semantic checks.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "reader.h"
#include "scanner.h"
#include "parser.h"
#include "semantics.h"
#include "error.h"
#include "debug.h"
#include "ast.h"

Token *currentToken;
Token *lookAhead;

extern Type* intType;
extern Type* charType;
extern SymTab* symtab;
extern Object *readiFunction, *readcFunction;
extern Object *writeiProcedure, *writecProcedure, *writelnProcedure;

static int scopeRoutineId(Scope *s) {
  Object *o = s->owner;
  if (o->kind == OBJ_PROGRAM) return o->progAttrs->routineId;
  if (o->kind == OBJ_FUNCTION) return o->funcAttrs->routineId;
  return o->procAttrs->routineId;
}

static int scopeDepth(Scope *s) {
  int d = 0;
  for (Scope *p = s->outer; p; p = p->outer) ++d;
  return d;
}

static int distanceTo(Scope *home) {
  int n = 0;
  for (Scope *s = symtab->currentScope; s != home; s = s->outer) ++n;
  return n;
}

void scan(void) {
  Token* tmp = currentToken;
  currentToken = lookAhead;
  lookAhead = getValidToken();
  free(tmp);
}

void eat(TokenType tokenType) {
  if (lookAhead->tokenType == tokenType) {
    scan();
  } else missingToken(tokenType, lookAhead->lineNo, lookAhead->colNo);
}

static AstStmt *parseStatements(void);

void compileProgram(void) {
  Object* program;

  eat(KW_PROGRAM);
  eat(TK_IDENT);

  program = createProgramObject(currentToken->string);
  program->progAttrs->routineId = astNewRoutine(program->name, 0, 0, -1);
  enterBlock(program->progAttrs->scope);

  eat(SB_SEMICOLON);

  compileBlock();
  eat(SB_PERIOD);

  exitBlock();
}

void compileConstDecls(void) {
  Object* constObj;
  ConstantValue* constValue;

  if (lookAhead->tokenType == KW_CONST) {
    eat(KW_CONST);
    do {
      eat(TK_IDENT);
      checkFreshIdent(currentToken->string);
      constObj = createConstantObject(currentToken->string);
      declareObject(constObj);

      eat(SB_EQ);
      constValue = compileConstant();
      constObj->constAttrs->value = constValue;

      eat(SB_SEMICOLON);
    } while (lookAhead->tokenType == TK_IDENT);
  }
}

void compileTypeDecls(void) {
  Object* typeObj;
  Type* actualType;

  if (lookAhead->tokenType == KW_TYPE) {
    eat(KW_TYPE);
    do {
      eat(TK_IDENT);

      checkFreshIdent(currentToken->string);
      typeObj = createTypeObject(currentToken->string);
      declareObject(typeObj);

      eat(SB_EQ);
      actualType = compileType();
      typeObj->typeAttrs->actualType = actualType;

      eat(SB_SEMICOLON);
    } while (lookAhead->tokenType == TK_IDENT);
  }
}

void compileVarDecls(void) {
  Object* varObj;
  Type* varType;

  if (lookAhead->tokenType == KW_VAR) {
    eat(KW_VAR);
    do {
      eat(TK_IDENT);
      checkFreshIdent(currentToken->string);
      varObj = createVariableObject(currentToken->string);
      eat(SB_COLON);
      varType = compileType();
      varObj->varAttrs->type = varType;
      declareObject(varObj);
      eat(SB_SEMICOLON);
    } while (lookAhead->tokenType == TK_IDENT);
  }
}

void compileBlock(void) {
  compileConstDecls();
  compileTypeDecls();
  compileVarDecls();
  /* Snapshot all local slots before nested routines access them */
  int id = scopeRoutineId(symtab->currentScope);
  astSetupRoutine(id, symtab->currentScope);

  compileSubDecls();

  eat(KW_BEGIN);
  AstStmt *body = parseStatements();
  eat(KW_END);
  astSetBody(id, body);
}

void compileSubDecls(void) {
  while ((lookAhead->tokenType == KW_FUNCTION) || (lookAhead->tokenType == KW_PROCEDURE)) {
    if (lookAhead->tokenType == KW_FUNCTION)
      compileFuncDecl();
    else compileProcDecl();
  }
}

void compileFuncDecl(void) {
  Object* funcObj;
  Type* returnType;
  int parentId = scopeRoutineId(symtab->currentScope);
  int depth = scopeDepth(symtab->currentScope) + 1;

  eat(KW_FUNCTION);
  eat(TK_IDENT);

  checkFreshIdent(currentToken->string);
  funcObj = createFunctionObject(currentToken->string);
  funcObj->funcAttrs->routineId = astNewRoutine(funcObj->name, 1, depth, parentId);
  declareObject(funcObj);

  enterBlock(funcObj->funcAttrs->scope);

  compileParams();

  eat(SB_COLON);
  returnType = compileBasicType();
  funcObj->funcAttrs->returnType = returnType;

  eat(SB_SEMICOLON);

  compileBlock();

  eat(SB_SEMICOLON);

  exitBlock();
}

void compileProcDecl(void) {
  Object* procObj;
  int parentId = scopeRoutineId(symtab->currentScope);
  int depth = scopeDepth(symtab->currentScope) + 1;

  eat(KW_PROCEDURE);
  eat(TK_IDENT);

  checkFreshIdent(currentToken->string);
  procObj = createProcedureObject(currentToken->string);
  procObj->procAttrs->routineId = astNewRoutine(procObj->name, 0, depth, parentId);
  declareObject(procObj);

  enterBlock(procObj->procAttrs->scope);

  compileParams();

  eat(SB_SEMICOLON);
  compileBlock();

  eat(SB_SEMICOLON);

  exitBlock();
}

ConstantValue* compileUnsignedConstant(void) {
  ConstantValue* constValue = NULL;
  Object* obj;

  switch (lookAhead->tokenType) {
  case TK_NUMBER:
    eat(TK_NUMBER);
    constValue = makeIntConstant(currentToken->value);
    break;
  case TK_IDENT:
    eat(TK_IDENT);

    obj = checkDeclaredConstant(currentToken->string);
    constValue = duplicateConstantValue(obj->constAttrs->value);

    break;
  case TK_CHAR:
    eat(TK_CHAR);
    constValue = makeCharConstant(currentToken->string[0]);
    break;
  default:
    error(ERR_INVALID_CONSTANT, lookAhead->lineNo, lookAhead->colNo);
    break;
  }
  return constValue;
}

ConstantValue* compileConstant(void) {
  ConstantValue* constValue;

  switch (lookAhead->tokenType) {
  case SB_PLUS:
    eat(SB_PLUS);
    constValue = compileConstant2();
    break;
  case SB_MINUS:
    eat(SB_MINUS);
    constValue = compileConstant2();
    constValue->intValue = - constValue->intValue;
    break;
  case TK_CHAR:
    eat(TK_CHAR);
    constValue = makeCharConstant(currentToken->string[0]);
    break;
  default:
    constValue = compileConstant2();
    break;
  }
  return constValue;
}

ConstantValue* compileConstant2(void) {
  ConstantValue* constValue = NULL;
  Object* obj;

  switch (lookAhead->tokenType) {
  case TK_NUMBER:
    eat(TK_NUMBER);
    constValue = makeIntConstant(currentToken->value);
    break;
  case TK_IDENT:
    eat(TK_IDENT);
    obj = checkDeclaredConstant(currentToken->string);
    if (obj->constAttrs->value->type == TP_INT)
      constValue = duplicateConstantValue(obj->constAttrs->value);
    else
      error(ERR_UNDECLARED_INT_CONSTANT, currentToken->lineNo, currentToken->colNo);
    break;
  default:
    error(ERR_INVALID_CONSTANT, lookAhead->lineNo, lookAhead->colNo);
    break;
  }
  return constValue;
}

Type* compileType(void) {
  Type* type = NULL;
  Type* elementType;
  int arraySize;
  Object* obj;

  switch (lookAhead->tokenType) {
  case KW_INTEGER:
    eat(KW_INTEGER);
    type = makeIntType();
    break;
  case KW_CHAR:
    eat(KW_CHAR);
    type = makeCharType();
    break;
  case KW_ARRAY:
    eat(KW_ARRAY);
    eat(SB_LSEL);
    eat(TK_NUMBER);

    arraySize = currentToken->value;

    eat(SB_RSEL);
    eat(KW_OF);
    elementType = compileType();
    type = makeArrayType(arraySize, elementType);
    break;
  case TK_IDENT:
    eat(TK_IDENT);
    obj = checkDeclaredType(currentToken->string);
    type = duplicateType(obj->typeAttrs->actualType);
    break;
  default:
    error(ERR_INVALID_TYPE, lookAhead->lineNo, lookAhead->colNo);
    break;
  }
  return type;
}

Type* compileBasicType(void) {
  Type* type = NULL;

  switch (lookAhead->tokenType) {
  case KW_INTEGER:
    eat(KW_INTEGER);
    type = makeIntType();
    break;
  case KW_CHAR:
    eat(KW_CHAR);
    type = makeCharType();
    break;
  default:
    error(ERR_INVALID_BASICTYPE, lookAhead->lineNo, lookAhead->colNo);
    break;
  }
  return type;
}

void compileParams(void) {
  if (lookAhead->tokenType == SB_LPAR) {
    eat(SB_LPAR);
    compileParam();
    while (lookAhead->tokenType == SB_SEMICOLON) {
      eat(SB_SEMICOLON);
      compileParam();
    }
    eat(SB_RPAR);
  }
}

void compileParam(void) {
  Object* param;
  Type* type;
  enum ParamKind paramKind = PARAM_VALUE;

  if (lookAhead->tokenType == KW_VAR) {
    paramKind = PARAM_REFERENCE;
    eat(KW_VAR);
  }

  eat(TK_IDENT);
  checkFreshIdent(currentToken->string);
  param = createParameterObject(currentToken->string, paramKind);
  eat(SB_COLON);
  type = compileBasicType();
  param->paramAttrs->type = type;
  declareObject(param);
}

/* ---------------- AST-building expressions & statements ---------------- */

static AstExpr *parseExpression(void);
static AstStmt *parseStatement(void);
static int at(TokenType t) { return lookAhead->tokenType == t; }

static void wrongCount(void) {
  error(ERR_PARAMETERS_ARGUMENTS_INCONSISTENCY, currentToken->lineNo, currentToken->colNo);
}

static AstDesignator parseDesignator(Object *obj, int byReference) {
  AstDesignator d;
  memset(&d, 0, sizeof(d));
  Scope *home;
  if (obj->kind == OBJ_VARIABLE) {
    home = obj->varAttrs->scope;
    d.word = obj->varAttrs->localOffset;
    d.baseType = obj->varAttrs->type;
  } else if (obj->kind == OBJ_PARAMETER) {
    home = obj->paramAttrs->scope;
    d.word = obj->paramAttrs->localOffset;
    d.baseType = obj->paramAttrs->type;
    d.isRef = (obj->paramAttrs->kind == PARAM_REFERENCE);
  } else {
    home = obj->funcAttrs->scope;
    d.word = 0;
    d.baseType = obj->funcAttrs->returnType;
  }
  d.ownerId = scopeRoutineId(home);
  d.levels = distanceTo(home);
  d.isArray = (d.baseType->typeClass == TP_ARRAY);
  d.elemType = d.baseType;
  strncpy(d.name, obj->name, MAX_IDENT_LEN);

  astMarkAccess(scopeRoutineId(symtab->currentScope), d.ownerId, d.word,
                d.levels, byReference, d.isRef, d.isArray);

  int cap = 0;
  while (at(SB_LSEL)) {
    eat(SB_LSEL);
    AstExpr *idx = parseExpression();
    checkIntType(idx->type);
    checkArrayType(d.elemType);
    d.elemType = d.elemType->elementType;
    if (d.indexCount == cap) {
      cap = cap ? cap * 2 : 4;
      d.indices = realloc(d.indices, cap * sizeof(AstExpr *));
      d.strides = realloc(d.strides, cap * sizeof(int));
    }
    d.indices[d.indexCount] = idx;
    d.strides[d.indexCount] = 4 * sizeOfType(d.elemType);
    d.indexCount++;
    eat(SB_RSEL);
  }
  checkBasicType(d.elemType);
  return d;
}

static AstDesignator parseLValue(int byReference) {
  eat(TK_IDENT);
  return parseDesignator(checkDeclaredLValueIdent(currentToken->string), byReference);
}

static void parseArgs(Object *obj, AstExpr ***outArgs, int **outByRef, int *outCount) {
  ObjectNode *param = (obj->kind == OBJ_FUNCTION)
      ? obj->funcAttrs->paramList : obj->procAttrs->paramList;
  int count = 0, n = 0;
  for (ObjectNode *p = param; p; p = p->next) ++count;
  AstExpr **argv = count ? calloc(count, sizeof(AstExpr *)) : NULL;
  int *byRef = count ? calloc(count, sizeof(int)) : NULL;
  if (at(SB_LPAR)) {
    eat(SB_LPAR);
    for (;;) {
      if (!param) wrongCount();
      ParameterAttributes *formal = param->object->paramAttrs;
      if (formal->kind == PARAM_REFERENCE) {
        AstDesignator d = parseLValue(1);
        checkTypeEquality(d.elemType, formal->type);
        argv[n] = astVar(d);
        byRef[n] = 1;
      } else {
        argv[n] = parseExpression();
        checkTypeEquality(argv[n]->type, formal->type);
        byRef[n] = 0;
      }
      ++n;
      param = param->next;
      if (!at(SB_COMMA)) break;
      eat(SB_COMMA);
    }
    if (param) wrongCount();
    eat(SB_RPAR);
  } else if (param) wrongCount();
  *outArgs = argv;
  *outByRef = byRef;
  *outCount = n;
}

static int builtinKind(Object *obj) {
  if (obj == readiFunction) return 1;
  if (obj == readcFunction) return 2;
  if (obj == writeiProcedure) return 3;
  if (obj == writecProcedure) return 4;
  if (obj == writelnProcedure) return 5;
  return 0;
}

static AstExpr *parseFuncCall(Object *obj) {
  AstExpr **argv = NULL;
  int *byRef = NULL;
  int argc = 0;
  parseArgs(obj, &argv, &byRef, &argc);
  int b = builtinKind(obj);
  int cid = -1, slev = -1;
  if (!b) {
    Scope *callee = obj->funcAttrs->scope;
    cid = obj->funcAttrs->routineId;
    slev = distanceTo(callee->outer);
  }
  return astFuncCall(cid, b, slev, obj->name, obj->funcAttrs->returnType,
                     argv, byRef, argc);
}

static AstExpr *parseFactor(void) {
  if (at(TK_NUMBER) || at(TK_CHAR)) {
    scan();
    if (currentToken->tokenType == TK_NUMBER)
      return astInt(intType, currentToken->value);
    return astChar(charType, currentToken->value);
  }
  if (at(SB_LPAR)) {
    eat(SB_LPAR);
    AstExpr *e = parseExpression();
    eat(SB_RPAR);
    return e;
  }
  if (at(TK_IDENT)) {
    eat(TK_IDENT);
    Object *obj = checkDeclaredIdent(currentToken->string);
    if (obj->kind == OBJ_FUNCTION) return parseFuncCall(obj);
    if (obj->kind == OBJ_CONSTANT) {
      ConstantValue *c = obj->constAttrs->value;
      return c->type == TP_INT ? astInt(intType, c->intValue)
                               : astChar(charType, c->charValue);
    }
    if (obj->kind == OBJ_PARAMETER || obj->kind == OBJ_VARIABLE) {
      return astVar(parseDesignator(obj, 0));
    }
    error(ERR_INVALID_FACTOR, currentToken->lineNo, currentToken->colNo);
  }
  error(ERR_INVALID_FACTOR, lookAhead->lineNo, lookAhead->colNo);
  exit(EXIT_FAILURE);
}

static int moreTerms(void) { return at(SB_PLUS) || at(SB_MINUS); }
static int moreFactors(void) { return at(SB_TIMES) || at(SB_SLASH); }

static AstExpr *parseTerm(void) {
  AstExpr *left = parseFactor();
  while (moreFactors()) {
    TokenType op = lookAhead->tokenType;
    scan();
    checkIntType(left->type);
    AstExpr *right = parseFactor();
    checkIntType(right->type);
    left = astBinary(op, left, right, intType);
  }
  switch (lookAhead->tokenType) {
    case SB_PLUS: case SB_MINUS: case KW_TO: case KW_DO: case SB_RPAR:
    case SB_COMMA: case SB_EQ: case SB_NEQ: case SB_LE: case SB_LT:
    case SB_GE: case SB_GT: case SB_RSEL: case SB_SEMICOLON: case KW_END:
    case KW_ELSE: case KW_THEN: break;
    default: error(ERR_INVALID_TERM, lookAhead->lineNo, lookAhead->colNo);
  }
  return left;
}

static AstExpr *parseExpression(void) {
  TokenType sign = moreTerms() ? lookAhead->tokenType : TK_NONE;
  if (sign != TK_NONE) scan();
  AstExpr *left = parseTerm();
  while (moreTerms()) {
    TokenType op = lookAhead->tokenType;
    scan();
    checkIntType(left->type);
    AstExpr *right = parseTerm();
    checkIntType(right->type);
    left = astBinary(op, left, right, intType);
  }
  /* The lab grammar applies a leading sign to the entire Expression2. */
  if (sign != TK_NONE) checkIntType(left->type);
  if (sign == SB_MINUS) left = astUnary(SB_MINUS, left, intType);
  return left;
}

static AstCond parseCondition(void) {
  AstExpr *a = parseExpression();
  checkBasicType(a->type);
  TokenType op = lookAhead->tokenType;
  if (op < SB_EQ || op > SB_GE)
    error(ERR_INVALID_COMPARATOR, lookAhead->lineNo, lookAhead->colNo);
  scan();
  AstExpr *b = parseExpression();
  checkTypeEquality(a->type, b->type);
  return (AstCond){op, a, b};
}

static AstStmt *parseStatement(void) {
  if (at(SB_SEMICOLON) || at(KW_END) || at(KW_ELSE)) return astEmpty();
  switch (lookAhead->tokenType) {
    case TK_IDENT: {
      AstDesignator lhs = parseLValue(0);
      eat(SB_ASSIGN);
      AstExpr *rhs = parseExpression();
      checkTypeEquality(lhs.elemType, rhs->type);
      return astAssign(lhs, rhs);
    }
    case KW_CALL: {
      eat(KW_CALL);
      eat(TK_IDENT);
      Object *obj = checkDeclaredProcedure(currentToken->string);
      AstExpr **argv = NULL;
      int *byRef = NULL;
      int argc = 0;
      parseArgs(obj, &argv, &byRef, &argc);
      int b = builtinKind(obj);
      int cid = -1, slev = -1;
      if (!b) {
        Scope *callee = obj->procAttrs->scope;
        cid = obj->procAttrs->routineId;
        slev = distanceTo(callee->outer);
      }
      return astProcCall(cid, b, slev, obj->name, argv, byRef, argc);
    }
    case KW_BEGIN: {
      eat(KW_BEGIN);
      AstStmt *blk = parseStatements();
      eat(KW_END);
      return blk;
    }
    case KW_IF: {
      eat(KW_IF);
      AstCond cond = parseCondition();
      eat(KW_THEN);
      AstStmt *th = parseStatement();
      AstStmt *el = NULL;
      if (at(KW_ELSE)) {
        eat(KW_ELSE);
        el = parseStatement();
      }
      return astIf(cond, th, el);
    }
    case KW_WHILE: {
      eat(KW_WHILE);
      AstCond cond = parseCondition();
      eat(KW_DO);
      AstStmt *body = parseStatement();
      return astWhile(cond, body);
    }
    case KW_FOR: {
      eat(KW_FOR);
      AstDesignator var = parseLValue(0);
      eat(SB_ASSIGN);
      AstExpr *init = parseExpression();
      checkTypeEquality(var.elemType, init->type);
      eat(KW_TO);
      AstExpr *limit = parseExpression();
      checkTypeEquality(var.elemType, limit->type);
      eat(KW_DO);
      AstStmt *body = parseStatement();
      return astFor(var, init, limit, body);
    }
    default:
      error(ERR_INVALID_STATEMENT, lookAhead->lineNo, lookAhead->colNo);
      exit(EXIT_FAILURE);
  }
}

static AstStmt *parseStatements(void) {
  int cap = 8, count = 0;
  AstStmt **items = calloc(cap, sizeof(AstStmt *));
  items[count++] = parseStatement();
  while (at(SB_SEMICOLON)) {
    eat(SB_SEMICOLON);
    if (count == cap) {
      cap *= 2;
      items = realloc(items, cap * sizeof(AstStmt *));
    }
    items[count++] = parseStatement();
  }
  return astBlock(items, count);
}

void compileStatements(void) {
  (void)parseStatements();
}

int compile(char *fileName) {
  if (openInputStream(fileName) == IO_ERROR)
    return IO_ERROR;

  currentToken = NULL;
  lookAhead = getValidToken();

  astReset();
  initSymTab();

  compileProgram();
  if (lookAhead->tokenType != TK_EOF) missingToken(TK_EOF, lookAhead->lineNo, lookAhead->colNo);

  cleanSymTab();
  free(currentToken);
  free(lookAhead);
  closeInputStream();
  return IO_SUCCESS;
}
