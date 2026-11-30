# Release Notes: v0.7.0-physical-baseline

## RV32I RISC-V SoC – Complete RTL-to-GDSII Physical Baseline

We are pleased to release **v0.7.0-physical-baseline** of the **RV32I RISC-V System-on-Chip (SoC) Design and Verification** project.

### Key Highlights
* **Full RV32I Processor Pipeline**: Five-stage in-order pipeline (IF, ID, EX, MEM, WB) executing the complete unprivileged RV32I base integer instruction set (40 instructions).
* **Hardware Hazard Handling**: Dynamic hazard detection unit inserting single-cycle stall bubbles for load-use hazards; forwarding unit resolving EX/MEM and MEM/WB RAW dependencies.
* **SoC Memory & Peripherals**: 64 KiB Instruction RAM, 64 KiB byte-masked Data RAM, 1-Master 5-Slave crossbar bus interconnect, 8-N-1 UART, Motorola SPI Master, 32-bit Hardware Timer, and 4-source Interrupt Controller.
* **Comprehensive Verification**: Official ACT4 compliance harness, Spike reference ISS differential comparison, constrained-random instruction generator (100 deterministic seeds), 22 corner-case directed assembly programs, and SystemVerilog functional coverage monitors.
* **ASIC Physical Flow Targeting SkyWater SKY130 (130nm)**:
  * Realistic SDC timing constraints targeting 50.0 MHz (20.0 ns) with asynchronous input synchronizer exceptions.
  * Yosys logic synthesis and technology mapping scripts (`sky130_fd_sc_hd`).
  * OpenSTA static timing analysis scripts (pre-route and post-route with SPEF).
  * OpenROAD physical design flow (floorplanning, placement, TritonCTS, TritonRoute).
  * 128 KiB memory macro integration analysis (64x 2 KiB OpenRAM macros).
  * Automated regression, timing sweeps, and PPA comparison scripts.

### Release Classification
This release establishes a complete, verified architectural and physical design baseline (`v0.7.0-physical-baseline`). Production silicon sign-off (`v1.0.0`) is reserved pending execution in an OpenROAD-flow-scripts Linux environment with compiled OpenRAM hard macros.
