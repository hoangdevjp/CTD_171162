#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "regalloc.h"
#include "riscv.h"

static const char *PHYS_NAME[23] = {
  "s1","s2","s3","s4","s5","s6","s7","s8","s9","s10","s11",
  "t0","t1","t2","t3",
  "a0","a1","a2","a3","a4","a5","a6","a7"
};

static void *xcalloc(size_t n, size_t sz) {
  void *p = calloc(n ? n : 1, sz);
  if (!p) { fprintf(stderr, "Out of memory\n"); exit(EXIT_FAILURE); }
  return p;
}

static inline void bitSet(uint64_t *b, int k) { b[k >> 6] |= (uint64_t)1 << (k & 63); }
static inline int bitGet(const uint64_t *b, int k) { return (int)((b[k >> 6] >> (k & 63)) & 1); }

static void markReachable(IrProgram *prog, int id) {
  if (id < 0 || id >= prog->count) return;
  IrFunc *f = &prog->funcs[id];
  if (f->reachable) return;
  f->reachable = 1;
  for (int i = 0; i < f->codeCount; ++i) {
    if (f->code[i].kind == TAC_CALL) {
      markReachable(prog, f->code[i].calleeId);
    }
  }
}

static void propagateStaticLinks(IrProgram *prog) {
  for (int k = 0; k < prog->count; ++k) {
    prog->funcs[k].needsStaticLink = prog->funcs[k].usesOuter;
  }
  int changed;
  do {
    changed = 0;
    for (int k = 0; k < prog->count; ++k) {
      IrFunc *f = &prog->funcs[k];
      if (!f->reachable) continue;
      for (int i = 0; i < f->codeCount; ++i) {
        Tac *t = &f->code[i];
        if (t->kind != TAC_CALL) continue;
        IrFunc *g = &prog->funcs[t->calleeId];
        if (g->needsStaticLink && t->levels > 0 && !f->needsStaticLink) {
          f->needsStaticLink = 1;
          changed = 1;
        }
      }
    }
  } while (changed);
}

static void addInterf(uint64_t *adj, int W, int u, int v) {
  if (u == v || u < 0 || v < 0) return;
  bitSet(adj + (size_t)u * W, v);
  bitSet(adj + (size_t)v * W, u);
}

static int canUse(const uint64_t *adj, int W, const int *color, int V, int v, int r) {
  for (int u = 0; u < V; ++u) {
    if (color[u] == r && bitGet(adj + (size_t)v * W, u)) return 0;
  }
  return 1;
}

static void allocateFunc(IrProgram *prog, IrFunc *f) {
  int N = f->codeCount;
  int V = f->vregCount;
  int W = (V + 63) / 64;
  if (W == 0) W = 1;

  int *labelPos = xcalloc(f->labelCount + 1, sizeof(int));
  for (int i = 0; i < f->labelCount; ++i) labelPos[i] = N;
  for (int i = 0; i < N; ++i) {
    if (f->code[i].kind == TAC_LABEL) labelPos[f->code[i].label] = i;
  }

  uint64_t *useSet = xcalloc((size_t)N * W, sizeof(uint64_t));
  uint64_t *liveIn = xcalloc((size_t)N * W, sizeof(uint64_t));
  uint64_t *liveOut = xcalloc((size_t)N * W, sizeof(uint64_t));
  uint64_t *adj = xcalloc((size_t)V * W, sizeof(uint64_t));

  /* 1. Compute use/def sets and static use counts */
  for (int i = 0; i < N; ++i) {
    Tac *t = &f->code[i];
    uint64_t *u = useSet + (size_t)i * W;
    if (t->dst >= 0) f->vregs[t->dst].uses++;
    if (t->a.kind == VAL_VREG) { bitSet(u, t->a.val); f->vregs[t->a.val].uses++; }
    if (t->b.kind == VAL_VREG) { bitSet(u, t->b.val); f->vregs[t->b.val].uses++; }
    if (t->kind == TAC_CALL) {
      for (int j = 0; j < t->argc; ++j) {
        if (t->args[j].kind == VAL_VREG) {
          bitSet(u, t->args[j].val);
          f->vregs[t->args[j].val].uses++;
        }
      }
    }
  }

  /* 2. Backward dataflow liveness analysis until fixed point */
  uint64_t *tmpOut = xcalloc(W, sizeof(uint64_t));
  int changed;
  do {
    changed = 0;
    for (int i = N - 1; i >= 0; --i) {
      Tac *t = &f->code[i];
      memset(tmpOut, 0, (size_t)W * sizeof(uint64_t));
      int s0 = -1, s1 = -1;
      if (t->kind == TAC_JMP) {
        s0 = labelPos[t->label];
      } else if (t->kind == TAC_BR) {
        s0 = (i + 1 < N) ? i + 1 : -1;
        s1 = labelPos[t->label];
      } else if (t->kind == TAC_RET) {
        /* no successor */
      } else {
        s0 = (i + 1 < N) ? i + 1 : -1;
      }
      if (s0 >= 0 && s0 < N) {
        for (int w = 0; w < W; ++w) tmpOut[w] |= liveIn[(size_t)s0 * W + w];
      }
      if (s1 >= 0 && s1 < N) {
        for (int w = 0; w < W; ++w) tmpOut[w] |= liveIn[(size_t)s1 * W + w];
      }
      uint64_t *lo = liveOut + (size_t)i * W;
      uint64_t *li = liveIn + (size_t)i * W;
      uint64_t *us = useSet + (size_t)i * W;
      for (int w = 0; w < W; ++w) {
        lo[w] = tmpOut[w];
        uint64_t newIn = tmpOut[w];
        if (t->dst >= 0 && (t->dst >> 6) == w)
          newIn &= ~((uint64_t)1 << (t->dst & 63));
        newIn |= us[w];
        if (newIn != li[w]) {
          li[w] = newIn;
          changed = 1;
        }
      }
    }
  } while (changed);

  /* 3. Build interference graph and detect call/syscall crossings */
  for (int v1 = 0; v1 < V; ++v1) {
    if (!f->vregs[v1].isParam) continue;
    for (int v2 = v1 + 1; v2 < V; ++v2) {
      if (f->vregs[v2].isParam) addInterf(adj, W, v1, v2);
    }
    if (N > 0) {
      for (int v2 = 0; v2 < V; ++v2) {
        if (bitGet(liveIn, v2)) addInterf(adj, W, v1, v2);
      }
    }
  }

  for (int i = 0; i < N; ++i) {
    Tac *t = &f->code[i];
    uint64_t *lo = liveOut + (size_t)i * W;

    if (t->kind == TAC_CALL) {
      for (int v = 0; v < V; ++v) {
        if (v != t->dst && bitGet(lo, v)) f->vregs[v].crossesCall = 1;
      }
    } else if (t->kind == TAC_READI || t->kind == TAC_READC ||
               t->kind == TAC_WRITEI || t->kind == TAC_WRITEC ||
               t->kind == TAC_WRITELN) {
      for (int v = 0; v < V; ++v) {
        if (v != t->dst && bitGet(lo, v)) f->vregs[v].crossesSyscall = 1;
      }
    }

    if (t->dst >= 0) {
      int skipSrc = (t->kind == TAC_MOV && t->a.kind == VAL_VREG) ? t->a.val : -1;
      for (int v = 0; v < V; ++v) {
        if (v != t->dst && v != skipSrc && bitGet(lo, v)) {
          addInterf(adj, W, t->dst, v);
        }
      }
    }
  }

  /* 4. Priority graph coloring */
  int *color = xcalloc(V, sizeof(int));
  for (int v = 0; v < V; ++v) color[v] = -1;

  int leaf = (!f->hasCalls && !f->hasSyscalls);
  int usedReg[23] = {0};

  /* Pre-color leaf function incoming args into a0..a7 */
  if (leaf && f->id != 0) {
    for (int v = 0; v < V; ++v) {
      if (f->vregs[v].isParam && f->vregs[v].paramIndex < 8) {
        int r = 15 + f->vregs[v].paramIndex;
        color[v] = r;
        usedReg[r] = 1;
      }
    }
    /* Coalesce function result into a0 if it does not interfere with a0 */
    for (int v = 0; v < V; ++v) {
      if (f->vregs[v].isResult && color[v] < 0) {
        if (canUse(adj, W, color, V, v, 15)) {
          color[v] = 15;
          usedReg[15] = 1;
        }
      }
    }
  }

  /* Sort remaining vregs: variables & call-crossers first, then by use count desc */
  int *order = xcalloc(V, sizeof(int));
  int orderN = 0;
  for (int v = 0; v < V; ++v) {
    if (color[v] < 0) order[orderN++] = v;
  }
  for (int i = 0; i < orderN; ++i) {
    for (int j = i + 1; j < orderN; ++j) {
      VregInfo *a = &f->vregs[order[i]];
      VregInfo *b = &f->vregs[order[j]];
      int pa = (a->isVar || a->crossesCall) ? 1 : 0;
      int pb = (b->isVar || b->crossesCall) ? 1 : 0;
      if (pb > pa || (pb == pa && b->uses > a->uses)) {
        int tmp = order[i]; order[i] = order[j]; order[j] = tmp;
      }
    }
  }

  for (int idx = 0; idx < orderN; ++idx) {
    int v = order[idx];
    VregInfo *vi = &f->vregs[v];
    int chosen = -1;

    if (leaf && f->id != 0) {
      /* Leaf subroutine: prefer a0..a7, then t0..t3, then s1..s11 */
      for (int r = 15; r <= 22 && chosen < 0; ++r)
        if (canUse(adj, W, color, V, v, r)) chosen = r;
      for (int r = 11; r <= 14 && chosen < 0; ++r)
        if (canUse(adj, W, color, V, v, r)) chosen = r;
      if (chosen < 0 && vi->uses >= 3) {
        for (int r = 0; r <= 10 && chosen < 0; ++r)
          if (canUse(adj, W, color, V, v, r)) chosen = r;
      }
    } else if (f->id == 0) {
      /* main: s1..s11 cost 0 save/restore!
       * Variables and call-crossers prefer s1..s11; short temps prefer t0..t3 then s1..s11. */
      if (vi->isVar || vi->crossesCall) {
        for (int r = 0; r <= 10 && chosen < 0; ++r)
          if (canUse(adj, W, color, V, v, r)) chosen = r;
        if (chosen < 0 && !vi->crossesCall) {
          for (int r = 11; r <= 14 && chosen < 0; ++r)
            if (canUse(adj, W, color, V, v, r)) chosen = r;
        }
      } else {
        for (int r = 11; r <= 14 && chosen < 0; ++r)
          if (canUse(adj, W, color, V, v, r)) chosen = r;
        for (int r = 0; r <= 10 && chosen < 0; ++r)
          if (canUse(adj, W, color, V, v, r)) chosen = r;
      }
    } else {
      /* Non-leaf subroutine: call-crossers must use s1..s11; others prefer t0..t3 */
      if (vi->crossesCall) {
        for (int r = 0; r <= 10 && chosen < 0; ++r)
          if (canUse(adj, W, color, V, v, r)) chosen = r;
      } else {
        for (int r = 11; r <= 14 && chosen < 0; ++r)
          if (canUse(adj, W, color, V, v, r)) chosen = r;
        if (chosen < 0 && vi->uses >= 3) {
          for (int r = 0; r <= 10 && chosen < 0; ++r)
            if (canUse(adj, W, color, V, v, r)) chosen = r;
        }
      }
    }

    if (chosen >= 0) {
      color[v] = chosen;
      usedReg[chosen] = 1;
      vi->physReg = PHYS_NAME[chosen];
    } else {
      /* Spill to lowest non-interfering spill slot */
      int slot = 0;
      for (;; ++slot) {
        int clash = 0;
        for (int u = 0; u < V; ++u) {
          if (f->vregs[u].spillSlot == slot && bitGet(adj + (size_t)v * W, u)) {
            clash = 1;
            break;
          }
        }
        if (!clash) break;
      }
      vi->spillSlot = slot;
      if (slot + 1 > f->spillCount) f->spillCount = slot + 1;
    }
  }

  for (int v = 0; v < V; ++v) {
    if (color[v] >= 0) f->vregs[v].physReg = PHYS_NAME[color[v]];
  }

  /* Record callee-saved registers that must be preserved in subroutines */
  f->savedCount = 0;
  if (f->id != 0) {
    for (int r = 0; r <= 10; ++r) {
      if (usedReg[r]) f->savedList[f->savedCount++] = PHYS_NAME[r];
    }
  }

  /* Does any callee need our own frame pointer as static link? */
  int childNeedsMyFrame = 0;
  for (int i = 0; i < N; ++i) {
    if (f->code[i].kind == TAC_CALL && f->code[i].levels == 0 &&
        prog->funcs[f->code[i].calleeId].needsStaticLink) {
      childNeedsMyFrame = 1;
      break;
    }
  }

  f->framed = f->hasInMemory || f->spillCount > 0 || f->needsStaticLink ||
              childNeedsMyFrame || f->argc > 8 ||
              (f->id != 0 && (f->hasCalls || f->savedCount > 0));
  f->frameBytes = f->framed
      ? align16(4 * (f->frameWords + f->spillCount + f->savedCount))
      : 0;

  free(labelPos);
  free(useSet);
  free(liveIn);
  free(liveOut);
  free(adj);
  free(tmpOut);
  free(color);
  free(order);
}

void regallocRun(IrProgram *prog) {
  markReachable(prog, 0);
  propagateStaticLinks(prog);
  for (int k = 0; k < prog->count; ++k) {
    if (prog->funcs[k].reachable) {
      allocateFunc(prog, &prog->funcs[k]);
    }
  }
}
