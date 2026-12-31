/* Command line driver for the KPL to RV32IM compiler. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "reader.h"
#include "parser.h"
#include "codegen.h"

int main(int argc, char **argv) {
  int ir = 0, dump = 0;
  if (argc < 3 || !strcmp(argv[1],argv[2])) goto usage;
  for (int i=3; i<argc; i++) {
    if (!strcmp(argv[i], "-ir")) ir = 1;
    else if (!strcmp(argv[i], "-dump")) dump = 1;
    else goto usage;
  }
  initCodeBuffer();
  if (compile(argv[1]) == IO_ERROR) {
    perror(argv[1]);
    return EXIT_FAILURE;
  }
  if (ir) printCodeBuffer();
  if (serialize(argv[2]) == IO_ERROR) {
    perror(argv[2]);
    return EXIT_FAILURE;
  }
  cleanCodeBuffer();
  if (dump) {
    FILE *f = fopen(argv[2], "r");
    if (!f) return EXIT_FAILURE;
    int c;
    while ((c = fgetc(f)) != EOF) putchar(c);
    fclose(f);
  }
  return 0;
usage:
  fprintf(stderr, "Usage: kplc input.kpl output.s [-ir] [-dump]\n");
  return EXIT_FAILURE;
}
