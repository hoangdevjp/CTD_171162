CC = gcc
CFLAGS = -std=c11 -Wall -Wextra -O2
SRC = $(wildcard *.c)
HEADERS = $(wildcard *.h)
EXE = kplc
ifeq ($(OS),Windows_NT)
EXE = kplc.exe
endif

$(EXE): $(SRC) $(HEADERS)
	$(CC) $(CFLAGS) $(SRC) -o $@

.PHONY: demo
demo: $(EXE)
	./$(EXE) ../tests/swap.kpl swap.s -dump
