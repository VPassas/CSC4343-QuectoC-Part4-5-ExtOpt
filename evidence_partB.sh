#!/usr/bin/env bash
# Part B evidence
cd "$(dirname "$0")"
bash build.sh || exit 1
E=evidence/partB
mkdir -p "$E"
SRC=examples/factorial_focus_do_while.qc

# 1. Original IR then the single supplied optimization command
./build/quectoc --emit-llvm "$SRC" > build/factorial.raw.ll
opt-18 -S -passes='default<O1>' build/factorial.raw.ll -o build/factorial.optimized.ll
echo "selected loop: do-while ($SRC), k = 6" > "$E/selected_loop.txt"

for v in raw optimized; do
  cp "build/factorial.$v.ll" "$E/factorial.$v.ll"
  nl -ba "build/factorial.$v.ll" > "$E/ir_$v.numbered.txt"

  # 2. Verify the module
  llvm-as-18 "build/factorial.$v.ll" -o "build/factorial.$v.bc"
  opt-18 -passes=verify -disable-output "build/factorial.$v.bc" && echo "verify $v: OK" > "$E/verify_$v.txt"

  #3. CFGs full and compact
  opt-18 -passes=dot-cfg -cfg-heat-colors=false -disable-output -cfg-func-name=main -cfg-dot-filename-prefix="$E/cfg_full_$v" "build/factorial.$v.ll" 2>/dev/null
  opt-18 -passes=dot-cfg-only -cfg-heat-colors=false -disable-output -cfg-func-name=main -cfg-dot-filename-prefix="$E/cfg_compact_$v" "build/factorial.$v.ll" 2>/dev/null
  dot -Tsvg "$E/cfg_full_$v.main.dot"    -o "$E/cfg_full_$v.svg"
  dot -Tsvg "$E/cfg_compact_$v.main.dot" -o "$E/cfg_compact_$v.svg"

  #4. x86 with identical backend settings for both
  llc-18 -O0 -mtriple=x86_64-pc-linux-gnu -mcpu=x86-64 -relocation-model=pic -x86-asm-syntax=intel -filetype=asm "build/factorial.$v.ll" -o "$E/factorial.$v.s"
  nl -ba "$E/factorial.$v.s" > "$E/x86_$v.numbered.txt"

  # 5. Native program and run
  gcc -m64 -c "$E/factorial.$v.s" -o "build/factorial.$v.o"
  gcc -m64 -no-pie "build/factorial.$v.o" -o "build/factorial.$v"
  { echo "\$ ./build/factorial.$v"; "./build/factorial.$v"; echo "native status: $?"; } > "$E/native_$v.txt"
done

#6. Size comparison
{
  echo "lines:"; wc -l build/factorial.raw.ll build/factorial.optimized.ll "$E/factorial.raw.s" "$E/factorial.optimized.s"
  for v in raw optimized; do
    echo "--- $v IR instruction counts"
    for op in alloca load store mul add icmp br call ret; do
      printf "%-7s %s\n" "$op" "$(grep -cE "^\s+(%[^ ]+ = )?(tail )?$op " "build/factorial.$v.ll")"
    done
  done
} > "$E/comparison_counts.txt"

echo "Part B evidence written to $E/"
find "$E" -type f | sort
