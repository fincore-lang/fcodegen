# fCodegen — Verified Zero-Toolchain Multi-Target Compiler Backend for fMIR

`fCodegen` is the pure-FinCore, zero-LLVM, zero-GCC compiler backend for [`fincore-lang/fmir`](https://github.com/fincore-lang/fmir), with SAT/bitvector translation validation powered by [`fincore-lang/fsolve`](https://github.com/fincore-lang/fsolve):

- **`opt/`** — Proof-preserving optimizer (constant folding, copy propagation, `PFDischarged` assert elision, DCE, bounded E-Graph algebraic rewrites).
- **`backend/x64/`** — x86-64 `MInst` + ISLE declarative peephole rewriter + **Alive2 SAT/BV bit-exact verifier** + static Linux **ELF64** linker + static Windows **PE32+ (`.exe`)** linker.
- **`backend/wasm/`** — WebAssembly 1.0 binary backend (single-block fast path + universal `loop + br_table` CFG dispatch).
- **`backend/rp2040/`** — ARMv6-M Cortex-M0+ Thumb-16 encoder + RP2040 Boot2 MPEG-2 CRC32 + Microsoft UF2 + built-in Thumb-16 VM.
- **`backend/avr/`** — ATmega32U4 8-bit AVR encoder + Intel HEX + built-in bit-accurate AVR VM.
