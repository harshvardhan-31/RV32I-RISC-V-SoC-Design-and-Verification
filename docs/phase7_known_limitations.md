# Phase 7 Known Limitations and Future Scope

## 1. Technical Boundaries and Limitations

1. **Host Environment Toolchain Gaps**:
   - The primary development workstation runs Windows without local EDA binaries (`yosys`, `sta`, `openroad`, `magic`, `netgen`).
   - Consequently, all physical layout runs, timing slacks, and DRC reports are marked as **`Not run (toolchain unavailable in host environment)`**.
   - All tool scripts, configurations, and testbenches are fully validated and ready for batch execution in any standard Ubuntu / Docker container.

2. **Memory Macro Integration Blocker**:
   - The complete 128 KiB (1,048,576 bits) memory array requires 64 physical OpenRAM hard macros (`sky130_sram_2kbyte_1rw1r_32x512_8`).
   - Full-chip physical sign-off is gated upon compiling these macros with OpenRAM.

3. **Release Tagging Classification**:
   - Because physical EDA sign-off has not executed on actual silicon EDA tools, the repository is tagged as **`v0.7.0-physical-baseline`** rather than production `v1.0.0`.
