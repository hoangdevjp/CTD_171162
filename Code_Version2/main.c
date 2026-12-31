/* Run the grammar twice. The first pass checks the source and measures
 * required storage. The second writes assembly straight to the destination. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "reader.h"
#include "parser.h"
#include "riscv.h"

int main(int argc, char **argv) {
  if ((argc != 3 && argc != 4) || (argc == 4 && strcmp(argv[3], "-dump")) ||
      !strcmp(argv[1], argv[2])) {
    fprintf(stderr, "Usage: kplc input.kpl output.s [-dump]\n");
    return EXIT_FAILURE;
  }
  startPass(NULL);
  if (compile(argv[1]) == IO_ERROR) { perror(argv[1]); return EXIT_FAILURE; }
  FILE *f = fopen(argv[2], "w");
  if (!f) { perror(argv[2]); return EXIT_FAILURE; }
  startPass(f);
  if (compile(argv[1]) == IO_ERROR) { perror(argv[1]); return EXIT_FAILURE; }
  finish();
  int failed = ferror(f);
  if (fclose(f) || failed) { perror(argv[2]); return EXIT_FAILURE; }
  if (argc == 4) {
    f = fopen(argv[2], "r");
    if (!f) { perror(argv[2]); return EXIT_FAILURE; }
    int c;
    while ((c = fgetc(f)) != EOF) putchar(c);
    fclose(f);
  }
  return EXIT_SUCCESS;
}
