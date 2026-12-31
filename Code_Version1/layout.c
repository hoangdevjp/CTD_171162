/* Capture metadata while the parser still owns the symbol table.
 * An entry J skips nested declarations. Its patched target is the frame INT.
 * Body INT/DCT pairs around a CALL are markers, not RV stack adjustments.
 */
#include <stdlib.h>
#include <string.h>
#include "riscv.h"
Routine routines[CODE_SIZE], *fn;
Instruction *ir;
int labels[CODE_SIZE];

void fail(const char *reason) {
  fprintf(stderr, "RV32IM: %s\n",reason);
  exit(EXIT_FAILURE);
}

static int entry(Scope *s) {
  Object *o = s->owner;
  if (o->kind == OBJ_FUNCTION) return o->funcAttrs->codeAddress;
  if (o->kind == OBJ_PROCEDURE) return o->procAttrs->codeAddress;
  return 0;
}

void recordBlock(Scope *s, int pc) {
  if (pc != entry(s)) return;
  if (pc >= CODE_SIZE) fail("too many instructions");
  Routine *r = &routines[pc];
  r->id = pc;
  r->parent = s->outer ? entry(s->outer) : -1;
  r->function = s->owner->kind == OBJ_FUNCTION;
  strcpy(r->name,s->owner->name);
}

void recordFrame(Scope *s, CodeBlock *b) {
  Routine *r = &routines[entry(s)];
  if (r->slot) return;
  if (b->code[r->id].q != b->codeSize) fail("missing entry label");
  r->start = b->codeSize+1;
  r->words = s->frameSize;
  if (r->words < 4 || r->words > 524288) fail("invalid or oversized frame");
  r->slot = calloc(r->words,sizeof(Slot));
  if (!r->slot) fail("cannot allocate frame metadata");
  for (ObjectNode *n=s->objList; n; n=n->next) {
    Object *o=n->object;
    int q;
    if (o->kind == OBJ_PARAMETER) {
      q=o->paramAttrs->localOffset;
      r->argc++;
    } else if (o->kind == OBJ_VARIABLE) {
      q=o->varAttrs->localOffset;
      if (q<4 || q>=r->words || sizeOfType(o->varAttrs->type)<=0)
        fail("invalid array size");
      r->slot[q].array=o->varAttrs->type->typeClass==TP_ARRAY;
    } else continue;
    strcpy(r->slot[q].name,o->name);
  }
}

/* Shadow stack tracks the creator of each address. A reference argument
 * or an access from a nested routine forces an actual memory location. */
static int origin[CODE_SIZE], height[CODE_SIZE];

static Slot *locate(Routine *r, Instruction x) {
  for (int j=0; j<x.p; j++) {
    if (r->parent < 0) fail("bad lexical level");
    r=&routines[r->parent];
  }
  if (x.q<0 || x.q>=r->words) fail("bad frame offset");
  return &r->slot[x.q];
}

static void inspect(Routine *r, int count) {
  int d=0, markers=0;
  r->leaf=1;
  for (int i=r->start; i<count; ++i) {
    Instruction x=ir[i];
    height[i]=d;
    switch(x.op) {
    case OP_LA: case OP_LV: {
      Slot *s=locate(r,x);
      if (x.p) { s->escapes=1; r->nonlocal=1; }
      s->uses++;
      origin[d++]=x.op==OP_LA ? i : -1;
      break;
    }
    case OP_RC: case OP_RI: r->io=1; /* fall through */
    case OP_LC: origin[d++]=-1; break;
    case OP_LI: case OP_NEG:
      if (!d) fail("empty operand stack");
      origin[d-1]=-1; break;
    case OP_CV:
      if (!d) fail("nothing to copy");
      origin[d]=origin[d-1]; d++; break;
    case OP_ST:
      d-=2;
      if (d>=0 && origin[d]>=0 && ir[origin[d]].q==0 && ir[i+1].op!=OP_EF)
        locate(r,ir[origin[d]])->escapes=1;
      break;
    case OP_AD: case OP_SB: case OP_ML: case OP_DV:
    case OP_EQ: case OP_NE: case OP_GT: case OP_GE: case OP_LT: case OP_LE:
      if (d<2) fail("missing operand");
      d--;
      if (x.op!=OP_AD) origin[d-1]=-1;
      break;
    case OP_WLN: r->io=1; break;
    case OP_WRC: case OP_WRI: r->io=1; d--; break;
    case OP_INT: markers++; break;
    case OP_DCT: if (x.q==1) d--; break;
    case OP_CALL: {
      Routine *callee=&routines[x.q];
      if (!callee->slot || --markers<0 || d<callee->argc)
        fail("invalid call or missing arguments");
      r->leaf=0;
      d-=callee->argc;
      for (int j=d; j<d+callee->argc; j++)
        if (origin[j]>=0) locate(r,ir[origin[j]])->escapes=1;
      if (callee->function) origin[d++]=-1;
      break;
    }
    case OP_FJ: d--; /* fall through */
    case OP_J:
      if (x.q < r->start || x.q>=count) fail("unknown jump target");
      /* A FOR back edge carries [address,current]. Its fall-through
       * label is reached only by FJ, with [address] remaining. */
      if (x.op==OP_J && x.q<i && ir[i+1].op==OP_DCT && ir[i+1].q==1) d--;
      labels[x.q]=1;
      break;
    case OP_EF: case OP_EP: case OP_HL:
      if (d || markers) fail("unbalanced routine");
      r->end=i;
      for (int j=r->start; j<i; j++) {
        Instruction y=ir[j];
        if ((y.op==OP_J || y.op==OP_FJ) &&
            (y.q>i || height[j]-(y.op==OP_FJ)!=height[y.q]))
          fail("incompatible stack heights at label");
      }
      return;
    default: fail("unexpected IR operation");
    }
    if (d<0) fail("operand underflow");
    if (d>r->peak) r->peak=d;
  }
  fail("missing return");
}

void analyse(CodeBlock *b) {
  ir=b->code;
  for (int i=0;i<b->codeSize;i++) {
    Routine *r=&routines[i];
    if (!r->slot) continue;
    inspect(r,b->codeSize);
    r->bytes=align16(4*(r->words+r->peak));
  }
}
