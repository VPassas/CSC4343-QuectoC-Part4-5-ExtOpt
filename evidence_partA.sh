#!/usr/bin/env bash
# Part A evidence
set -uo pipefail
cd "$(dirname "$0")"
bash build.sh || exit 1
E=evidence/partA
mkdir -p "$E/tests" "$E/focused"

# 1. Provided tests: output or diagnostic + status + whether IR was produced
for t in do_once do_many do_missing_semicolon do_scope_error; do
  {
    echo "\$ ./build/quectoc --emit-llvm tests/$t.qc"
    ./build/quectoc --emit-llvm tests/$t.qc > "build/$t.ll" 2> "build/$t.err"
    status=$?
    cat "build/$t.err"
    echo "compiler status: $status"
    if [ -s "build/$t.ll" ]; then
      echo "IR bytes: $(wc -c < build/$t.ll)"
      echo "lli-18 output:"; lli-18 "build/$t.ll"; echo "program status: $?"
    else
      echo "IR bytes: 0 (no LLVM IR emitted)"
    fi
  } > "$E/tests/$t.txt" 2>&1
done

# 2. Focused factorial with k = 0, 1, 6
for k in 0 1 6; do
  sed "s/^let k = 6;/let k = $k;/" examples/factorial_focus_do_while.qc > "build/focus_k$k.qc"
  {
    echo "\$ focused factorial with k = $k"
    ./build/quectoc --emit-llvm "build/focus_k$k.qc" > "build/focus_k$k.ll"; echo "compiler status: $?"
    echo "lli-18 output:"; lli-18 "build/focus_k$k.ll"; echo "program status: $?"
  } > "$E/tests/focused_k$k.txt" 2>&1
done

#3. Original vs adapted choose programs (regression)
for f in choose_factorials choose_factorials_do_while; do
  {
    ./build/quectoc --emit-llvm "examples/$f.qc" > "build/$f.ll"; echo "compiler status: $?"
    lli-18 "build/$f.ll"; echo "program status: $?"
  } > "$E/tests/$f.txt" 2>&1
done
diff examples/choose_factorials.qc examples/choose_factorials_do_while.qc > "$E/tests/choose_diff.txt"

#  4. Focused loop: source, IR, CFG, x86 (nl -ba numbers for annotation)
F=examples/factorial_focus_do_while.qc
cp "$F" "$E/focused/factorial_focus_do_while.qc"
nl -ba "$F" > "$E/focused/source.numbered.txt"
./build/quectoc --emit-llvm "$F" > "$E/focused/factorial_focus_do_while.ll"
nl -ba "$E/focused/factorial_focus_do_while.ll" > "$E/focused/ir.numbered.txt"
llvm-as-18 "$E/focused/factorial_focus_do_while.ll" -o build/focus.bc
opt-18 -passes=verify -disable-output build/focus.bc && echo "verify: OK" > "$E/focused/verify.txt"
opt-18 -passes=dot-cfg -cfg-heat-colors=false -disable-output -cfg-func-name=main -cfg-dot-filename-prefix="$E/focused/cfg_full" "$E/focused/factorial_focus_do_while.ll" 2>/dev/null
opt-18 -passes=dot-cfg-only -cfg-heat-colors=false -disable-output -cfg-func-name=main -cfg-dot-filename-prefix="$E/focused/cfg_compact" "$E/focused/factorial_focus_do_while.ll" 2>/dev/null
dot -Tsvg "$E/focused/cfg_full.main.dot"    -o "$E/focused/cfg_full.svg"
dot -Tsvg "$E/focused/cfg_compact.main.dot" -o "$E/focused/cfg_compact.svg"
llc-18 -O0 -mtriple=x86_64-pc-linux-gnu -mcpu=x86-64 -relocation-model=pic -x86-asm-syntax=intel -filetype=asm "$E/focused/factorial_focus_do_while.ll" -o "$E/focused/factorial_focus_do_while.s"
nl -ba "$E/focused/factorial_focus_do_while.s" > "$E/focused/x86.numbered.txt"
gcc -m64 -c "$E/focused/factorial_focus_do_while.s" -o build/focus.o
gcc -m64 -no-pie build/focus.o -o build/focus
{ ./build/focus; echo "native status: $?"; } > "$E/focused/native_run.txt"

echo "Part A evidence written to $E/"
find "$E" -type f | sort
