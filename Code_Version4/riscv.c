#include <stdio.h>
#include <string.h>
#include "riscv.h"

static int skipSerial;

static int spillOffset(const IrFunc *f, int vreg) {
  return 4 * (f->frameWords + f->vregs[vreg].spillSlot);
}

static const char *loadVal(const IrFunc *f, TacVal v, const char *scratch) {
  if (v.kind == VAL_IMM) {
    if (v.val == 0) return "zero";
    emit("    li %s, %d", scratch, v.val);
    return scratch;
  }
  const VregInfo *vi = &f->vregs[v.val];
  if (vi->physReg) return vi->physReg;
  mem("lw", scratch, spillOffset(f, v.val), "s0");
  return scratch;
}

static const char *dstReg(const IrFunc *f, int vreg, const char *scratch) {
  return f->vregs[vreg].physReg ? f->vregs[vreg].physReg : scratch;
}

static void storeDst(const IrFunc *f, int vreg, const char *reg) {
  const VregInfo *vi = &f->vregs[vreg];
  if (vi->physReg) move(vi->physReg, reg);
  else mem("sw", reg, spillOffset(f, vreg), "s0");
}

static void emitLabelName(char *buf, size_t sz, int funcId, int lbl) {
  if (funcId == 0) snprintf(buf, sz, "L%d", lbl);
  else snprintf(buf, sz, "L%d_%d", funcId, lbl);
}

static void emitFunc(const IrProgram *prog, const IrFunc *f) {
  if (f->id == 0) {
    emit("main:");
  } else {
    emit("\nP%d_%s:", f->id, f->name);
  }
  emit("    # %s: frame %d bytes", f->name, f->frameBytes);
  for (int i = 0; i < f->vregCount; ++i) {
    const VregInfo *vi = &f->vregs[i];
    if (vi->isVar && vi->name[0] && vi->physReg) {
      emit("    # %s -> %s", vi->name, vi->physReg);
    }
  }

  /* Prologue */
  if (f->framed) {
    if (f->id == 0) emit("    andi sp, sp, -16");
    offset("sp", "sp", -f->frameBytes);
    if (f->id != 0) {
      mem("sw", "s0", 4, "sp");
      if (f->hasCalls) mem("sw", "ra", 8, "sp");
      if (f->needsStaticLink) mem("sw", "t5", 12, "sp");
    }
    move("s0", "sp");
    for (int i = 0; i < f->savedCount; ++i) {
      mem("sw", f->savedList[i], 4 * (f->frameWords + f->spillCount + i), "s0");
    }
  }

  /* Incoming parameters */
  for (int i = 0; i < f->argc; ++i) {
    int w = f->paramWord[i];
    if (f->slotInMemory[w]) {
      if (i < 8) {
        mem("sw", args[i], 4 * w, "s0");
      } else {
        mem("lw", "t6", f->frameBytes + 4 * (i - 8), "s0");
        mem("sw", "t6", 4 * w, "s0");
      }
    } else if (f->slotToVreg[w] >= 0) {
      int v = f->slotToVreg[w];
      if (i < 8) {
        storeDst(f, v, args[i]);
      } else {
        mem("lw", "t6", f->frameBytes + 4 * (i - 8), "s0");
        storeDst(f, v, "t6");
      }
    }
  }

  int longFunc = (f->codeCount > 300);

  /* Body */
  for (int i = 0; i < f->codeCount; ++i) {
    const Tac *t = &f->code[i];
    char lbuf[32];

    switch (t->kind) {
      case TAC_LABEL:
        emitLabelName(lbuf, sizeof(lbuf), f->id, t->label);
        emit("%s:", lbuf);
        break;

      case TAC_CONST: {
        const char *rd = dstReg(f, t->dst, "t5");
        if (t->a.val == 0 && !f->vregs[t->dst].physReg) {
          storeDst(f, t->dst, "zero");
        } else {
          emit("    li %s, %d", rd, t->a.val);
          storeDst(f, t->dst, rd);
        }
        break;
      }

      case TAC_MOV: {
        const char *src = loadVal(f, t->a, "t5");
        storeDst(f, t->dst, src);
        break;
      }

      case TAC_BIN: {
        TacVal a = t->a, b = t->b;
        TokenType op = t->op;
        if ((op == SB_PLUS || op == SB_TIMES) && a.kind == VAL_IMM && b.kind == VAL_VREG) {
          TacVal tmp = a; a = b; b = tmp;
        }
        const char *rd = dstReg(f, t->dst, "t5");
        const char *rx = loadVal(f, a, "t5");

        if (b.kind == VAL_IMM) {
          int n = b.val;
          if ((op == SB_PLUS && fits(n)) || (op == SB_MINUS && n >= -2047 && n <= 2048)) {
            offset(rd, rx, op == SB_PLUS ? n : -n);
            storeDst(f, t->dst, rd);
            break;
          }
          if (op == SB_TIMES && n > 0 && !(n & (n - 1))) {
            int shift = 0;
            while (n > 1) { ++shift; n >>= 1; }
            if (shift) emit("    slli %s, %s, %d", rd, rx, shift);
            else move(rd, rx);
            storeDst(f, t->dst, rd);
            break;
          }
        }

        const char *ry = loadVal(f, b, "t6");
        const char *mn = op == SB_PLUS ? "add" : op == SB_MINUS ? "sub" :
                         op == SB_TIMES ? "mul" : "div";
        if (op == SB_SLASH && (b.kind != VAL_IMM || b.val == 0)) {
          guardDiv(ry, skipSerial++);
        }
        emit("    %s %s, %s, %s", mn, rd, rx, ry);
        storeDst(f, t->dst, rd);
        break;
      }

      case TAC_ADDR: {
        const char *rd = dstReg(f, t->dst, "t5");
        const char *base = scopeBase(t->levels, "t6");
        offset(rd, base, t->offset);
        storeDst(f, t->dst, rd);
        break;
      }

      case TAC_LOAD_SLOT: {
        const char *rd = dstReg(f, t->dst, "t5");
        const char *base = scopeBase(t->levels, "t6");
        mem("lw", rd, t->offset, base);
        storeDst(f, t->dst, rd);
        break;
      }

      case TAC_STORE_SLOT: {
        const char *src = loadVal(f, t->a, "t5");
        const char *base = scopeBase(t->levels, "t6");
        mem("sw", src, t->offset, base);
        break;
      }

      case TAC_LOAD_IND: {
        const char *rd = dstReg(f, t->dst, "t5");
        const char *ptr = loadVal(f, t->a, "t6");
        mem("lw", rd, 0, ptr);
        storeDst(f, t->dst, rd);
        break;
      }

      case TAC_STORE_IND: {
        const char *src = loadVal(f, t->b, "t5");
        const char *ptr = loadVal(f, t->a, "t6");
        mem("sw", src, 0, ptr);
        break;
      }

      case TAC_JMP:
        emitLabelName(lbuf, sizeof(lbuf), f->id, t->label);
        emit("    j %s", lbuf);
        break;

      case TAC_BR: {
        const char *rx = loadVal(f, t->a, "t5");
        const char *ry = loadVal(f, t->b, "t6");
        TokenType op = t->op;
        if (op == SB_GT || op == SB_LE) {
          const char *tmp = rx; rx = ry; ry = tmp;
        }
        const char *yes = op == SB_EQ ? "beq" : op == SB_NEQ ? "bne" :
                          (op == SB_LT || op == SB_GT) ? "blt" : "bge";
        const char *no  = op == SB_EQ ? "bne" : op == SB_NEQ ? "beq" :
                          (op == SB_LT || op == SB_GT) ? "bge" : "blt";
        emitLabelName(lbuf, sizeof(lbuf), f->id, t->label);
        if (longFunc) {
          int sk = skipSerial++;
          emit("    %s %s, %s, Ls%d", no, rx, ry, sk);
          emit("    j %s", lbuf);
          emit("Ls%d:", sk);
        } else {
          emit("    %s %s, %s, %s", yes, rx, ry, lbuf);
        }
        break;
      }

      case TAC_CALL: {
        int extra = t->argc > 8 ? align16(4 * (t->argc - 8)) : 0;
        if (extra) offset("sp", "sp", -extra);
        for (int j = 0; j < t->argc; ++j) {
          TacVal av = t->args[j];
          if (j < 8) {
            if (av.kind == VAL_IMM) emit("    li %s, %d", args[j], av.val);
            else move(args[j], loadVal(f, av, "t6"));
          } else {
            mem("sw", loadVal(f, av, "t6"), 4 * (j - 8), "sp");
          }
        }
        if (prog->funcs[t->calleeId].needsStaticLink) {
          move("t5", scopeBase(t->levels, "t5"));
        }
        emit("    jal ra, P%d_%s", t->calleeId, t->calleeName);
        if (extra) offset("sp", "sp", extra);
        if (t->dst >= 0) storeDst(f, t->dst, "a0");
        break;
      }

      case TAC_READI:
        syscall(5);
        storeDst(f, t->dst, "a0");
        break;

      case TAC_READC:
        syscall(12);
        storeDst(f, t->dst, "a0");
        break;

      case TAC_WRITEI:
        if (t->a.kind == VAL_IMM) emit("    li a0, %d", t->a.val);
        else move("a0", loadVal(f, t->a, "t6"));
        syscall(1);
        break;

      case TAC_WRITEC:
        if (t->a.kind == VAL_IMM) emit("    li a0, %d", t->a.val);
        else move("a0", loadVal(f, t->a, "t6"));
        syscall(11);
        break;

      case TAC_WRITELN:
        emit("    li a0, 10");
        syscall(11);
        break;

      case TAC_RET:
        if (t->a.kind != VAL_NONE) {
          if (t->a.kind == VAL_IMM) emit("    li a0, %d", t->a.val);
          else move("a0", loadVal(f, t->a, "t6"));
        }
        if (f->framed) {
          for (int k = 0; k < f->savedCount; ++k) {
            mem("lw", f->savedList[k], 4 * (f->frameWords + f->spillCount + k), "s0");
          }
          if (f->hasCalls) mem("lw", "ra", 8, "sp");
          mem("lw", "s0", 4, "sp");
          offset("sp", "sp", f->frameBytes);
        }
        emit("    ret");
        break;
    }
  }

  /* Main terminates via exit syscall */
  if (f->id == 0) {
    syscall(10);
  }
}

void riscvEmitProgram(const IrProgram *prog, FILE *out) {
  skipSerial = 0;
  output(out);
  emit(".text");
  emit(".globl main");
  /* Emit main first so RARS starts directly at main without needing a jump */
  emitFunc(prog, &prog->funcs[0]);
  for (int k = 1; k < prog->count; ++k) {
    if (prog->funcs[k].reachable) {
      emitFunc(prog, &prog->funcs[k]);
    }
  }
  finish();
}
