/* Version 1. Virtual operand indices are zero based. All addresses are
 * byte addresses; only the array index arithmetic comes in KPL words. */
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include "riscv.h"

/* Each temporary has its own word in the activation record. */
static int pointer[CODE_SIZE];
static const char *dest(int i, const char *scratch) {
  (void)i;
  return scratch;
}
static int spill(int i) { return 4*(fn->words+i); }

static const char *readOp(int i,const char *scratch) {
  mem("lw",scratch,spill(i),"s0");
  return scratch;
}

static void writeOp(int i,const char *reg,int address) {
  pointer[i]=address;
  mem("sw",reg,spill(i),"s0");
}

static void prologue(void) {
  if (fn->id==0) {
    emit("main:");
    emit("    andi sp, sp, -16");
  } else {
    emit("\nP%d_%s:",fn->id,fn->name);
  }
    emit("    # %s: frame %d bytes, %d KPL words",fn->name,fn->bytes,fn->words);
    offset("sp","sp",-fn->bytes);
    if (fn->id) {
      mem("sw","s0",4,"sp");
      mem("sw","ra",8,"sp");
      mem("sw","t5",12,"sp");
    }
    move("s0","sp");
  for (int i=0;i<fn->argc;i++) {
    const char *a;
    if (i<8) a=args[i];
    else {
      mem("lw","t6",fn->bytes+4*(i-8),"s0");
      a="t6";
    }
    mem("sw",a,16+4*i,"s0");
  }
}

static void epilogue(void) {
  if (!fn->id) { syscall(10); return; }
  if (fn->function) mem("lw","a0",0,"s0");
  mem("lw","ra",8,"sp");
  mem("lw","s0",4,"sp");
  offset("sp","sp",fn->bytes);
  emit("    ret");
}

/* The argument expressions have all run, in source order. Extra arguments
 * live above the callee's frame. The static link is passed separately. */
static int call(Instruction x,int depth) {
  Routine *callee=&routines[x.q];
  int base=depth-callee->argc;
  int extra=callee->argc>8 ? align16(4*(callee->argc-8)) : 0;
  offset("sp","sp",-extra);
  for (int i=0;i<callee->argc;i++) {
    if (i<8) move(args[i],readOp(base+i,args[i]));
    else mem("sw",readOp(base+i,"t6"),4*(i-8),"sp");
  }
    move("t5",scopeBase(x.p,"t5"));
  emit("    jal ra, P%d_%s",x.q,callee->name);
  offset("sp","sp",extra);
  if (callee->function) { writeOp(base,"a0",0); base++; }
  return base;
}

static void binary(int i,enum OpCode op,int pc) {
  const char *a=readOp(i,"t5");
  const char *b=readOp(i+1,"t6");
  const char *to=dest(i,"t5");
  int addr=op==OP_AD && pointer[i];
  if (addr) {
    emit("    slli t6, %s, 2",b);
    b="t6";
  }
  switch(op) {
  case OP_AD: emit("    add %s, %s, %s",to,a,b); break;
  case OP_SB: emit("    sub %s, %s, %s",to,a,b); break;
  case OP_ML: emit("    mul %s, %s, %s",to,a,b); break;
  case OP_DV:
    guardDiv(b,pc);
    emit("    div %s, %s, %s",to,a,b); break;
  case OP_EQ: case OP_NE:
    emit("    xor %s, %s, %s",to,a,b);
    emit("    %s %s, %s",op==OP_EQ?"seqz":"snez",to,to);
    break;
  default:
    if (op==OP_GT || op==OP_LE) emit("    slt %s, %s, %s",to,b,a);
    else emit("    slt %s, %s, %s",to,a,b);
    if (op==OP_LE || op==OP_GE) emit("    xori %s, %s, 1",to,to);
  }
  writeOp(i,to,addr);
}
static void body(void) {
  int d=0;
  prologue();
  for (int pc=fn->start;pc<fn->end;pc++) {
    Instruction x=ir[pc];
    const char *a,*b;
    if (labels[pc]) emit("L%d:",pc);
    switch(x.op) {
    case OP_LA: case OP_LV:
      a=dest(d,"t5");
      b=scopeBase(x.p,"t6");
      if (x.op==OP_LA) offset(a,b,4*x.q);
      else mem("lw",a,4*x.q,b);
      writeOp(d++,a,x.op==OP_LA); break;
    case OP_LC:
      a=dest(d,"t5");
      emit("    li %s, %d",a,x.q);
      writeOp(d++,a,0); break;
    case OP_CV:
      a=readOp(d-1,"t5");
      writeOp(d,a,pointer[d-1]); d++; break;
    case OP_LI:
      a=dest(d-1,"t5");
      mem("lw",a,0,readOp(d-1,"t6"));
      writeOp(d-1,a,0); break;
    case OP_ST:
      d-=2;
      a=readOp(d,"t5");
      b=readOp(d+1,"t6");
      mem("sw",b,0,a); break;
    case OP_NEG:
      a=dest(d-1,"t5");
      emit("    neg %s, %s",a,readOp(d-1,"t6"));
      writeOp(d-1,a,0); break;
    case OP_FJ:
      a=readOp(--d,"t5");
      emit("    bne %s, zero, pass_%d",a,pc);
      emit("    j L%d",x.q);
      emit("pass_%d:",pc); break;
    case OP_EQ: case OP_NE: case OP_LT: case OP_LE: case OP_GT: case OP_GE:
    case OP_AD: case OP_SB: case OP_ML: case OP_DV:
      d--; binary(d-1,x.op,pc); break;
    case OP_J:
      emit("    j L%d",x.q);
      /* FOR exit is reached from FJ, which consumed the comparison. */
      if (x.q<pc && ir[pc+1].op==OP_DCT && ir[pc+1].q==1) d--;
      break;
    case OP_INT: break;
    case OP_DCT: if (x.q==1) d--; break;
    case OP_CALL: d=call(x,d); break;
    case OP_RI: case OP_RC:
      syscall(x.op==OP_RI?5:12);
      writeOp(d++,"a0",0); break;
    case OP_WLN: emit("    li a0, 10"); syscall(11); break;
    case OP_WRI: case OP_WRC:
      move("a0",readOp(--d,"a0"));
      syscall(x.op==OP_WRI?1:11); break;
    default: fail("unsupported operation");
    }
  }
  if (labels[fn->end]) emit("L%d:",fn->end);
  epilogue();
}

void riscv(FILE *out,CodeBlock *block) {
  analyse(block);
  output(out);
  emit("# KPL RV32IM / V1 / RARS 1.6");
  emit(".text");
  emit(".globl main");
  for (int i=0;i<block->codeSize;i++) {
    fn=&routines[i];
    if (fn->slot) body();
    free(fn->slot);
  }
  finish();
}
