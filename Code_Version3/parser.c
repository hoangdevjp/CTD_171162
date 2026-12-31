/* 
 * @copyright (c) 2008, Hedspi, Hanoi University of Technology
 * @author Huu-Duc Nguyen
 * @version 1.0
 */
#include <stdio.h>
#include <stdlib.h>

#include "reader.h"
#include "scanner.h"
#include "parser.h"
#include "semantics.h"
#include "error.h"
#include "debug.h"
#include "riscv.h"

Token *currentToken;
Token *lookAhead;

extern Type* intType;
extern Type* charType;
extern SymTab* symtab;

void scan(void) {
  Token* tmp = currentToken;
  currentToken = lookAhead;
  lookAhead = getValidToken();
  free(tmp);
}

void eat(TokenType tokenType) {
  if (lookAhead->tokenType == tokenType) {
    //    printToken(lookAhead);
    scan();
  } else missingToken(tokenType, lookAhead->lineNo, lookAhead->colNo);
}

void compileProgram(void) {
  Object* program;

  eat(KW_PROGRAM);
  eat(TK_IDENT);

  program = createProgramObject(currentToken->string);
  program->progAttrs->routineId = newRoutine();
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
  compileSubDecls();

  beginRoutine(symtab->currentScope);
  eat(KW_BEGIN);
  compileStatements();
  eat(KW_END);
  endRoutine();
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

  eat(KW_FUNCTION);
  eat(TK_IDENT);

  checkFreshIdent(currentToken->string);
  funcObj = createFunctionObject(currentToken->string);
  funcObj->funcAttrs->routineId = newRoutine();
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

  eat(KW_PROCEDURE);
  eat(TK_IDENT);

  checkFreshIdent(currentToken->string);
  procObj = createProcedureObject(currentToken->string);
  procObj->procAttrs->routineId = newRoutine();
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
      error(ERR_UNDECLARED_INT_CONSTANT,currentToken->lineNo, currentToken->colNo);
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
    type =  makeIntType();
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

/* Expressions return the location of a value already computed. A destination
 * hint is valid only for the final operation of the complete right hand side. */
static Value expression(const char *target);
static void statement(void);
static int at(TokenType t) { return lookAhead->tokenType == t; }

static Place designator(Object *obj, int byReference) {
  Place p = locate(obj, byReference);
  while (at(SB_LSEL)) {
    eat(SB_LSEL);
    Value index = expression(NULL);
    checkIntType(index.type);
    checkArrayType(p.type);
    p = indexed(p, index);
    eat(SB_RSEL);
  }
  checkBasicType(p.type);
  return p;
}

static Place lvalue(int byReference) {
  eat(TK_IDENT);
  return designator(checkDeclaredLValueIdent(currentToken->string), byReference);
}

static void wrongCount(void) {
  error(ERR_PARAMETERS_ARGUMENTS_INCONSISTENCY, currentToken->lineNo, currentToken->colNo);
}

static Value call(Object *obj) {
  ObjectNode *param = obj->kind == OBJ_FUNCTION ?
      obj->funcAttrs->paramList : obj->procAttrs->paramList;
  int count = 0, n = 0;
  for (ObjectNode *p = param; p; p = p->next) ++count;
  Value *argv = count ? calloc(count, sizeof(Value)) : NULL;
  if (count && !argv) exit(EXIT_FAILURE);
  if (at(SB_LPAR)) {
    eat(SB_LPAR);
    for (;;) {
      if (!param) wrongCount();
      ParameterAttributes *formal = param->object->paramAttrs;
      if (formal->kind == PARAM_REFERENCE) {
        Place p = lvalue(1);
        checkTypeEquality(p.type, formal->type);
        argv[n] = addressOf(p);
      } else {
        argv[n] = expression(NULL);
        checkTypeEquality(argv[n].type, formal->type);
      }
      ++n;
      param = param->next;
      if (!at(SB_COMMA)) break;
      eat(SB_COMMA);
    }
    if (param) wrongCount();
    eat(SB_RPAR);
  } else if (param) wrongCount();
  Value result = invoke(obj, argv, n);
  free(argv);
  return result;
}

static Value factor(void) {
  if (at(TK_NUMBER) || at(TK_CHAR)) {
    scan();
    return literal(currentToken->tokenType == TK_NUMBER ? intType : charType,
                   currentToken->value);
  }
  if (at(SB_LPAR)) {
    eat(SB_LPAR);
    Value v = expression(NULL);
    eat(SB_RPAR);
    return v;
  }
  if (at(TK_IDENT)) {
    eat(TK_IDENT);
    Object *obj = checkDeclaredIdent(currentToken->string);
    if (obj->kind == OBJ_FUNCTION) return call(obj);
    if (obj->kind == OBJ_CONSTANT) {
      ConstantValue *c = obj->constAttrs->value;
      return c->type == TP_INT ? literal(intType, c->intValue) : literal(charType, c->charValue);
    }
    if (obj->kind == OBJ_PARAMETER || obj->kind == OBJ_VARIABLE) {
      Place p = designator(obj, 0);
      Value v = load(p);
      if (p.indirect) release(p.pointer);
      return v;
    }
    error(ERR_INVALID_FACTOR, currentToken->lineNo, currentToken->colNo);
  }
  error(ERR_INVALID_FACTOR, lookAhead->lineNo, lookAhead->colNo);
  exit(EXIT_FAILURE);
}

static int moreTerms(void) { return at(SB_PLUS) || at(SB_MINUS); }
static int moreFactors(void) { return at(SB_TIMES) || at(SB_SLASH); }

static Value term(const char *target) {
  Value left = factor();
  while (moreFactors()) {
    TokenType op = lookAhead->tokenType;
    scan();
    checkIntType(left.type);
    Value right = factor();
    checkIntType(right.type);
    left = binary(op, left, right, moreFactors() || moreTerms() ? NULL : target);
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

static Value expression(const char *target) {
  TokenType sign = moreTerms() ? lookAhead->tokenType : TK_NONE;
  if (sign != TK_NONE) scan();
  Value left = term(sign == SB_MINUS ? NULL : target);
  while (moreTerms()) {
    TokenType op = lookAhead->tokenType;
    scan();
    checkIntType(left.type);
    Value right = term(NULL);
    checkIntType(right.type);
    left = binary(op, left, right, moreTerms() || sign == SB_MINUS ? NULL : target);
  }
  /* The lab grammar applies a leading sign to the entire Expression2. */
  if (sign != TK_NONE) checkIntType(left.type);
  if (sign == SB_MINUS) left = binary(SB_MINUS, literal(intType, 0), left, target);
  return left;
}

static void condition(int dest) {
  Value a = expression(NULL);
  checkBasicType(a.type);
  TokenType op = lookAhead->tokenType;
  if (op < SB_EQ || op > SB_GE)
    error(ERR_INVALID_COMPARATOR, lookAhead->lineNo, lookAhead->colNo);
  scan();
  Value b = expression(NULL);
  checkTypeEquality(a.type, b.type);
  branchFalse(op, a, b, dest);
}

static Place assignment(void) {
  Place p = lvalue(0);
  eat(SB_ASSIGN);
  Value rhs = expression(p.reg);
  checkTypeEquality(p.type, rhs.type);
  store(p, rhs);
  return p;
}

static void statement(void) {
  if (at(SB_SEMICOLON) || at(KW_END) || at(KW_ELSE)) return;
  switch (lookAhead->tokenType) {
    case TK_IDENT: {
      Place p = assignment();
      if (p.indirect) release(p.pointer);
      break;
    }
    case KW_CALL:
      eat(KW_CALL);
      eat(TK_IDENT);
      call(checkDeclaredProcedure(currentToken->string));
      break;
    case KW_BEGIN:
      eat(KW_BEGIN);
      compileStatements();
      eat(KW_END);
      break;
    case KW_IF: {
      int no = label();
      eat(KW_IF);
      condition(no);
      eat(KW_THEN);
      statement();
      if (at(KW_ELSE)) {
        int done = label();
        emit("    j L%d", done);
        emit("L%d:", no);
        eat(KW_ELSE);
        statement();
        no = done;
      }
      emit("L%d:", no);
      break;
    }
    case KW_WHILE: {
      int top = label(), done = label();
      eat(KW_WHILE);
      emit("L%d:", top);
      condition(done);
      eat(KW_DO);
      statement();
      emit("    j L%d", top);
      emit("L%d:", done);
      break;
    }
    case KW_FOR: {
      int top = label(), done = label();
      eat(KW_FOR);
      Place p = assignment();
      eat(KW_TO);
      emit("L%d:", top);
      Value current = load(p);
      Value limit = expression(NULL);
      checkTypeEquality(p.type, limit.type);
      branchFalse(SB_LE, current, limit, done);
      eat(KW_DO);
      statement();
      current = load(p);
      Value next = binary(SB_PLUS, current, literal(intType, 1), p.reg);
      store(p, next);
      emit("    j L%d", top);
      emit("L%d:", done);
      if (p.indirect) release(p.pointer);
      break;
    }
    default:
      error(ERR_INVALID_STATEMENT, lookAhead->lineNo, lookAhead->colNo);
  }
}

void compileStatements(void) {
  statement();
  while (at(SB_SEMICOLON)) {
    eat(SB_SEMICOLON);
    statement();
  }
}



int compile(char *fileName) {
  if (openInputStream(fileName) == IO_ERROR)
    return IO_ERROR;

  currentToken = NULL;
  lookAhead = getValidToken();

  initSymTab();

  compileProgram();
  if (lookAhead->tokenType != TK_EOF) missingToken(TK_EOF, lookAhead->lineNo, lookAhead->colNo);

  cleanSymTab();
  free(currentToken);
  free(lookAhead);
  closeInputStream();
  return IO_SUCCESS;

}
