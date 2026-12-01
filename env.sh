#!/bin/bash
SRC=${1:-lexer.l}
NAME=${SRC%.l}

flex "$SRC" && gcc lex.yy.c -o "$NAME.exe" || exit 1

echo "=== Ready: type your text then press Enter. Ctrl+D to quit ==="
while IFS= read -e -r -p "> " line; do
    echo "$line" | ./"$NAME.exe"
done
echo
echo "Bye."
