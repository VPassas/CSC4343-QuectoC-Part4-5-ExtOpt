#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p build

bison -Wall -Werror -d --report=state -o build/parser.tab.c parser.y
flex -o build/lex.yy.c scanner.l

gcc -std=c11 -Wall -Wextra -Werror -pedantic -g -I. -Ibuild -D_POSIX_C_SOURCE=200809L \
    ast.c ast_dot.c semantic.c semantic_dot.c codegen.c main.c \
    build/parser.tab.c build/lex.yy.c -o build/quectoc
