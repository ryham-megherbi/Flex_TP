#!/bin/bash
SRC=${1:-lexer.l}
INPUT=${2:-test.txt}
NAME=${SRC%.l}

flex "$SRC" && gcc lex.yy.c -o "$NAME.exe" && ./"$NAME.exe" < "$INPUT" | tee resultat.txt
