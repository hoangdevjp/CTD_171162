/* V4: AST -> Three-Address Code (IR) -> Liveness & Register Allocation -> RV32IM. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "reader.h"
#include "parser.h"
#include "ast.h"
#include "ir.h"
#include "regalloc.h"
#include "riscv.h"

int main(int argc, char **argv) {
  int showAst = 0, showIr = 0, showDump = 0;
  if (argc < 3 || !strcmp(argv[1], argv[2])) {
    fprintf(stderr, "Usage: kplc input.kpl output.s [-ast] [-ir] [-dump]\n");
    return EXIT_FAILURE;
  }
  for (int i = 3; i < argc; ++i) {
    if (!strcmp(argv[i], "-ast")) showAst = 1;
    else if (!strcmp(argv[i], "-ir")) showIr = 1;
    else if (!strcmp(argv[i], "-dump")) showDump = 1;
    else {
      fprintf(stderr, "Usage: kplc input.kpl output.s [-ast] [-ir] [-dump]\n");
      return EXIT_FAILURE;
    }
  }

  /* Step 1-2: Parse KPL and build Abstract Syntax Tree */
  if (compile(argv[1]) == IO_ERROR) { perror(argv[1]); return EXIT_FAILURE; }
  if (showAst) astPrint(&astProgram, stdout);

  /* Step 3: Lower AST to Three-Address Code IR */
  IrProgram *ir = irBuild(&astProgram);

  /* Step 4: Liveness analysis and graph-coloring register allocation */
  regallocRun(ir);
  if (showIr) irPrint(ir, stdout);

  /* Step 5: Emit RV32IM assembly */
  FILE *f = fopen(argv[2], "w");
  if (!f) { perror(argv[2]); return EXIT_FAILURE; }
  riscvEmitProgram(ir, f);
  int failed = ferror(f);
  if (fclose(f) || failed) { perror(argv[2]); return EXIT_FAILURE; }

  if (showDump) {
    f = fopen(argv[2], "r");
    if (!f) { perror(argv[2]); return EXIT_FAILURE; }
    int c;
    while ((c = fgetc(f)) != EOF) putchar(c);
    fclose(f);
  }
  return EXIT_SUCCESS;
}
