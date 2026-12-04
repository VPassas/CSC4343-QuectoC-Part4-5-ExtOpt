# CSC4343 - QuectoC ExtOpt Parts 4&5 - Evangelos Passas

# Loop selected for Part B: do-while (`examples/factorial_focus_do_while.qc`, k = 6)

## BUILD (on bash)
# bash build.sh
# ./build/quectoc --emit-llvm examples/factorial_focus_do_while.qc > build/f.ll
# lli-18 build/f.ll

## Changed compiler files
# `scanner.l` - keyword `do` returns `KW_DO`
# `parser.y` - `KW_DO` token and the `DoWhile` statement rule
# `semantic.c` - `DoWhile` condition uses the existing Bool condition check
# `codegen.c` - `DoWhile` branch: body, condition test, repeat edge back to the body, exit

## Added files
# `examples/choose_factorials_do_while.qc` - choose program with the k! loop changed to a guarded do-while
# `examples/factorial_focus_do_while.qc` - the focused k! loop on its own (prints 720)
# `build.sh` - builds the compiler into `build/`
# `evidence_partA.sh`, `evidence_partB.sh` - regenerate the evidence folders

## Evidence
# `evidence/partA/tests/` - commands for the four tests, focused k = 0, 1, 6, original and adapted choose programs
# `evidence/partA/focused/` - numbered source, IR and x86, CFGs, verify, native run
# `evidence/partB/` - original vs optimized IR, CFGs, x86, verify and native runs

# Build is not commited except 'build/factorial.raw.ll` and `build/factorial.optimized.ll`