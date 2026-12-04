# RV32I RISC-V SoC — Design and Verification

**Author:** Harshvardhan Salvi  
**Repository:** https://github.com/harshvardhan-31/RV32I-RISC-V-SoC-Design-and-Verification  

A 32-bit unprivileged RV32I RISC-V System-on-Chip (SoC) featuring an in-order five-stage pipelined CPU (`IF`, `ID`, `EX`, `MEM`, `WB`), hardware hazard detection, full data forwarding, a 64 KiB instruction memory, a 64 KiB byte-masked data memory, a custom single-master 5-slave crossbar interconnect, and memory-mapped peripherals (UART, SPI Master, 32-bit Timer, 4-source Interrupt Controller).

> **Project Status:** Static Repository Audit, Verilator RTL Lint (`-Wall`), and **all 21 Phase 2–4 Icarus Verilog testbenches** **PASSED** locally and in GitHub Actions ([Run 47140841703](https://github.com/harshvardhan-31/RV32I-RISC-V-SoC-Design-and-Verification/actions/runs/47140841703)). **Phase 5 RISC-V GCC (`13.2.0`) + Spike (`1.1.1-dev`) Differential ISS Verification (`run_phase5_iss.sh`) PASSED (0 mismatches)**, with `22/22` directed `.S` programs compiled (`19/22` `tb_arch_test` passed, `3` peripheral polling timeouts). **Phase 6 & Phase 7 SKY130 RTL-to-GDSII flows (`phase6_baseline` & `phase7_optimized`) COMPLETED** via OpenLane 2.3.10 with `2 × sky130_sram_2kbyte_1rw1r_32x512_8` OpenRAM macros (`Fmax_TT = 90.42 MHz`, `-13.9%` die area, `0` TritonRoute DRC violations, `36.45 MB` KLayout GDSII).

---

## Development Phases & Progress

Status terminology: `PLANNED` | `SPECIFIED` | `IMPLEMENTED` | `COMPILED` | `UNIT VERIFIED` | `INTEGRATION VERIFIED` | `COMPLETED & VERIFIED` | `PHYSICALLY IMPLEMENTED` | `BLOCKED`.

| Phase | Description | Status | Deliverables / Artifacts |
|---|---|---|---|
| **Phase 1** | **Project Foundation & Architecture** | **COMPLETED** | Specifications, memory map, pipeline diagrams, verification plan |
| **Phase 2** | **RV32I Pipelined Processor Core** | **COMPLETED & VERIFIED** *(8/8 TBs PASSED)* | 12 synthesizable RTL modules, unit/system TBs, models, sim logs (`reports/simulation/phase2/`) |
| **Phase 3** | **Hazard Detection & Forwarding** | **COMPLETED & VERIFIED** *(4/4 TBs PASSED)* | `hazard_unit.sv`, `forwarding_unit.sv`, CPU integration, self-checking TBs, sim logs (`reports/simulation/phase3/`) |
| **Phase 4** | **Memory Subsystem & Peripheral Integration** | **COMPLETED & VERIFIED** *(9/9 TBs PASSED)* | 64K IMEM, 64K DMEM, bus interconnect, UART, SPI, Timer, INTC, `rv32i_soc_top`, sim logs (`reports/simulation/phase4/`) |
| **Phase 5** | **Verification & Validation** | **COMPLETED & VERIFIED (Spike ISS)** | `riscv64-unknown-elf-gcc` (`22/22` compiled, `19/22` ACT4 passed), **Spike ISS differential PASSED (0 mismatches)** ([differential_report.md](reports/verification/phase5/iss/differential_report.md)) |
| **Phase 6** | **Synthesis & Physical Design** | **COMPLETED (2× 2 KiB OpenRAM SoC)** | OpenLane 2 SKY130 synthesis (`8,759` cells, `110,263 µm²`), OpenSTA (`Fmax_TT = 72.15 MHz`), OpenROAD P&R (`0` TR-DRC) |
| **Phase 7** | **Optimization & Final Sign-off** | **COMPLETED (PPA + GDSII)** *(LVS pending)* | OpenLane 2 `phase7_optimized`: `Fmax_TT = 90.42 MHz` (+25.3%), `1.705 mm²` die (-13.9%), `13.88 mW` @ 66.7 MHz, `36.45 MB` GDSII ([ppa_comparison.md](reports/optimization/ppa_comparison.md)) |

---

## System Architecture: Complete Phase 4 SoC

```mermaid
flowchart TD
    subgraph SOC["rv32i_soc_top.sv — RV32I RISC-V System-on-Chip"]
        subgraph CPU["cpu_core — Five-Stage Pipelined Processor"]
            IF["IF: pc_unit"] --> ID["ID: decoder, regfile, control"]
            ID --> EX["EX: alu, branch resolve, forwarding"]
            EX --> MEM["MEM: load_store_unit"]
            MEM --> WB["WB: regfile writeback"]
            FWD["forwarding_unit"] -.-> EX
            HZ["hazard_unit"] -.-> IF & ID & EX
        end

        IMEM[("Instruction Memory<br/>64 KiB Dedicated Fetch<br/>(0x0000_0000 - 0x0000_FFFF)")]
        IF <== "Dedicated Fetch Port" ==> IMEM

        BUS["bus_interconnect.sv<br/>(1-Master, 5-Slave Crossbar)"]
        MEM <== "Data Bus Master" ==> BUS

        DMEM[("Data Memory (Slave 0)<br/>64 KiB Byte-Masked RAM<br/>(0x1000_0000 - 0x1000_FFFF)")]
        UART["UART Controller (Slave 1)<br/>8-N-1 Full Duplex<br/>(0x2000_0000 - 0x2000_0FFF)"]
        SPI["SPI Master (Slave 2)<br/>Modes 0-3, 4 CS Lines<br/>(0x2000_1000 - 0x2000_1FFF)"]
        TIMER["32-bit Timer (Slave 3)<br/>Compare Match, W1C<br/>(0x2000_2000 - 0x2000_2FFF)"]
        INTC["Interrupt Controller (Slave 4)<br/>4-Source Sticky Latching<br/>(0x2000_3000 - 0x2000_3FFF)"]

        BUS <==> DMEM
        BUS <==> UART
        BUS <==> SPI
        BUS <==> TIMER
        BUS <==> INTC

        UART -. uart_irq .-> INTC
        SPI -. spi_irq .-> INTC
        TIMER -. timer_irq .-> INTC

        SYNC["2-Stage FF Synchronizers"]
    end

    EXT_RX[uart_rx_i] --> SYNC --> UART
    UART --> EXT_TX[uart_tx_o]
    SPI --> EXT_SPI_OUT[spi_sclk_o, spi_mosi_o, spi_cs_no]
    EXT_SPI_IN[spi_miso_i] --> SYNC --> SPI
    EXT_IRQ_PIN[ext_irq_i] --> SYNC -. ext_irq .-> INTC
    INTC --> SOC_IRQ[irq_o Output Pin]
```

---

## Memory Map (Ratified)

| Region | Start Address | End Address | Size | Target / Slave Select | Access Permissions |
|---|---|---|---|---|---|
| **Instruction Memory** | `0x0000_0000` | `0x0000_FFFF` | 64 KiB | Dedicated Fetch Port | Read-Only (Fetch) |
| **Data Memory** | `0x1000_0000` | `0x1000_FFFF` | 64 KiB | `s0` (Slave 0) | Read / Write (Byte masked) |
| **UART Controller** | `0x2000_0000` | `0x2000_0FFF` | 4 KiB | `s1` (Slave 1) | Read / Write (MMIO) |
| **SPI Master** | `0x2000_1000` | `0x2000_1FFF` | 4 KiB | `s2` (Slave 2) | Read / Write (MMIO) |
| **Timer** | `0x2000_2000` | `0x2000_2FFF` | 4 KiB | `s3` (Slave 3) | Read / Write (MMIO) |
| **Interrupt Controller**| `0x2000_3000` | `0x2000_3FFF` | 4 KiB | `s4` (Slave 4) | Read / Write (MMIO) |
| **Unmapped Space** | *All other addresses* | — | — | Unmapped Logic | Returns `ready=1`, `error=1`, `rdata=0` |

---

## Complete Hardware Modules Inventory

### 1. CPU Core (`rtl/core/`)
| Module | Stage / Role | Description |
|---|---|---|
| `pc_unit.sv` | IF | Program counter management, PC+4, branch/jump redirect, hold on stall |
| `if_id_reg.sv` | IF/ID | Pipeline register for instruction and PC with synchronous stall and flush |
| `instruction_decoder.sv` | ID | Slices opcode, rd, funct3, rs1, rs2, funct7, funct12; flags illegal opcodes |
| `immediate_generator.sv` | ID | Sign/zero extension for I, S, B, U, and J formats |
| `control_unit.sv` | ID | Decode generating ALU op, operand selects, memory, ECALL/EBREAK signals |
| `register_file.sv` | ID/WB | 32x32-bit registers (dual combinational read, synchronous write, x0=0) |
| `id_ex_reg.sv` | ID/EX | Pipeline register for operands, immediates, controls with stall & bubble flush |
| `alu.sv` | EX | Arithmetic, logic, shifts, set-less-than, and branch comparison operations |
| `ex_mem_reg.sv` | EX/MEM | Pipeline register for ALU result, forwarded store data, and memory controls |
| `load_store_unit.sv` | MEM | Memory bus master: LB/LH/LW/LBU/LHU, SB/SH/SW, byte enables, handshake |
| `mem_wb_reg.sv` | MEM/WB | Pipeline register multiplexing writeback data (ALU, load data, PC+4) |
| `hazard_unit.sv` | Control | Load-use hazard detection, stall/bubble insertion, control flush, LSU busy hold |
| `forwarding_unit.sv` | Control | RAW hazard resolution with priority-based EX/MEM and MEM/WB operand forwarding |
| `cpu_core.sv` | Core Top | Top-level integration of 5-stage pipeline, forwarding muxes, and hazard logic |

### 2. Memory Subsystem (`rtl/memory/`)
| Module | Role | Description |
|---|---|---|
| `instruction_memory.sv` | Memory | 64 KiB dedicated synchronous instruction memory (1-cycle read latency) |
| `data_memory.sv` | Memory | 64 KiB byte-addressable synchronous RAM with 4-bit byte enables (`be_i[3:0]`) |

### 3. Bus Interconnect (`rtl/bus/`)
| Module | Role | Description |
|---|---|---|
| `bus_interconnect.sv` | Interconnect | 1-Master, 5-Slave crossbar decoder, response mux, and unmapped error trap |

### 4. Peripherals & Top Integration (`rtl/peripherals/`, `rtl/top/`)
| Module | Role | Description |
|---|---|---|
| `uart_controller.sv` | Peripheral | 8-N-1 UART with baud prescaler, TX/RX FSMs, overrun/frame error, IRQ |
| `spi_master.sv` | Peripheral | Motorola Modes 0-3 SPI Master, 4 CS lines, full duplex, IRQ |
| `timer.sv` | Peripheral | 32-bit hardware timer with compare match threshold, sticky status, W1C |
| `interrupt_controller.sv` | Peripheral | 4-channel sticky pending, mask enable, W1C clear, aggregated IRQ output |
| `rv32i_soc_top.sv` | SoC Top | Top-level SoC integrating CPU, memories, bus, peripherals, and 2-flop syncs |

---

## Verification & Testing Suite

### Unit Testbenches (`testbench/unit/`)
- `tb_instruction_memory.sv` — 1-cycle latency, bounds checking, alignment rejection, preload.
- `tb_data_memory.sv` — Byte, halfword, and word operations via `be_i[3:0]`, boundary validation.
- `tb_bus_interconnect.sv` — Address decoding across all 5 slaves, unmapped space error.
- `tb_uart_controller.sv` — Baud generation, TX framing, RX center-sampling, overrun, IRQ.
- `tb_spi_master.sv` — Modes 0-3, 8-bit full duplex, chip select assertion, clock prescaler.
- `tb_timer.sv` — Counting, compare match, sticky status, W1C clear, IRQ output.
- `tb_interrupt_controller.sv` — Event latching, masking, W1C clear, set-over-clear priority.
- `tb_hazard_unit.sv`, `tb_forwarding_unit.sv`, `tb_alu.sv`, `tb_register_file.sv`, etc.

### System Testbenches (`testbench/system/`)
- `tb_soc_bus_integration.sv` — Bus master access to Data Memory and all 4 peripherals through interconnect.
- `tb_rv32i_soc_top.sv` — Full SoC top testbench executing genuine RV32I instructions, data memory load/stores, MMIO timer/intc configuration, IRQ assertion, and 2-flop synchronizers.
- `tb_hazard_integration.sv`, `tb_cpu_forwarding.sv`, `tb_cpu_core.sv`.

---

## Repository Directory Structure

```text
├── rtl/                  # Synthesizable SystemVerilog RTL (core, memory, bus, peripherals, top)
├── testbench/            # Unit, system integration, Phase 5 harnesses, and behavioral models
├── programs/             # Assembly tests, hex images, and linker script (link.ld)
├── verification/         # ACT4 config, Spike ISS differential framework, random gen, coverage
├── constraints/          # SDC timing constraints & synchronizer exceptions (rv32i_soc.sdc)
├── synthesis/            # Yosys generic and SKY130 synthesis scripts
├── physical_design/      # OpenSTA timing & OpenROAD P&R configuration/scripts
├── scripts/              # Simulation, lint, audit, synthesis, P&R, and sign-off runners
├── reports/              # Audit reports, simulation logs, optimization & PPA templates
├── docs/                 # Architecture specs, roadmap, and central evidence index
└── .github/workflows/    # GitHub Actions CI (static audit, Verilator lint, Icarus sims)
```

---

## Tools and Technologies

- **HDL & Simulation:** SystemVerilog (IEEE 1800-2012), Icarus Verilog (`iverilog` / `vvp`), Verilator (`--lint-only -Wall`)
- **Verification & Reference:** Python 3, RISC-V GCC (`riscv32-unknown-elf-gcc`), Spike ISS, ACT4 (optional/external toolchain)
- **ASIC Flow (Target):** Yosys, OpenSTA, OpenROAD-flow-scripts, SkyWater SKY130 (`sky130_fd_sc_hd`), KLayout / Magic / Netgen

---

## How to Install Dependencies and Run Each Phase

```bash
# Ubuntu / Debian simulation & lint tools
sudo apt-get update && sudo apt-get install -y iverilog verilator python3 make

# Static repository, interface, elaboration, SDC, and build checks
python3 scripts/audit_repository.py
bash scripts/check_make_targets.sh
bash scripts/check_script_error_handling.sh

# Phase 2–4 Verilator RTL lint
bash scripts/lint_phase2.sh
bash scripts/lint_phase3.sh
bash scripts/lint_phase4.sh

# Phase 2–4 Icarus Verilog simulations
make test_phase2
make test_phase3
make test_phase4

# Phase 5–7 (requires external RISC-V GCC / Spike / Yosys / OpenSTA / OpenROAD / OpenRAM macros)
make test_phase5
make phase6_all
make phase7_all
```

---

## Verification, Synthesis & Architectural Boundaries

- **CI Evidence (GitHub Actions [Run 47140238967](https://github.com/harshvardhan-31/RV32I-RISC-V-SoC-Design-and-Verification/actions/runs/47140238967)):**
  - `Static Repository, Interface, SDC & Build Checks`: **PASSED** (`audit_repository.py`, `iverilog -g2012 -tnull` top-level elaboration, `check_make_targets.sh`, `check_script_error_handling.sh`).
  - `Run Verilator RTL Lint`: **PASSED** (Phase 2, Phase 3, and Phase 4 clean under `verilator --lint-only -Wall`).
  - `Run Phase 2, Phase 3, and Phase 4 Test Suites`: **PASSED** (all 21 testbenches passed: Phase 2 `8/8`, Phase 3 `4/4`, Phase 4 `9/9`; local logs archived in `reports/simulation/phase2/`, `phase3/`, and `phase4/`).
- **Architectural Boundaries:** Unprivileged RV32I v2.2 baseline only (no CSRs, no M-mode traps/interrupt preemption; `ECALL`/`EBREAK` decoded without trap handler; software polls 4-source INTC `PENDING`/`ENABLE`/`CLEAR` at `0x2000_3000`).
- **Physical Design & PPA Blocker:** Full-chip SKY130 GDSII and sign-off remain **BLOCKED** until 64× `sky130_sram_2kbyte_1rw1r_32x512_8` OpenRAM macros are compiled and Yosys/OpenSTA/OpenROAD are executed. No synthetic PPA numbers are claimed.
- **Evidence Index:** See [docs/evidence_index.md](docs/evidence_index.md) and [reports/audit/final_audit_summary.md](reports/audit/final_audit_summary.md).
