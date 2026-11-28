# Phase 5 Coverage Plan

## 1. Coverage Objectives
The Phase 5 verification environment targets both **RTL Code Coverage** (structural line, toggle, and branch coverage) and **SystemVerilog Functional Coverage** (architectural and microarchitectural state spaces).

## 2. Code Coverage Metric Requirements
* **Line Coverage**: Measures percentage of executed RTL statements in all core, memory, bus, and peripheral modules.
  * Target: > 90%
* **Toggle Coverage**: Tracks 0->1 and 1->0 transitions on pipeline control signals, bus signals, and peripheral interfaces.
  * Target: > 85%
* **Branch Coverage**: Evaluates all conditional decision paths (`if-else`, `case` statements) in the ALU, Hazard Unit, Forwarding Unit, and Bus Interconnect.
  * Target: > 85%
* **FSM Coverage**: Evaluates state transitions in the UART TX/RX state machines, SPI controller, and Load-Store Unit handshake states.
  * Target: 100% of defined valid states and transitions.

## 3. Functional Coverage Model (`functional_coverage_monitor.sv`)
Functional coverage is captured using SystemVerilog covergroups monitoring the SoC:
1. **Instruction Opcode & Format Coverage**: All 40 RV32I opcodes, funct3, and funct7 variants.
2. **Hazard & Forwarding Cross-Coverage**:
   * RAW Hazard Type x Source (EX/MEM vs. MEM/WB)
   * Load-Use Hazard x Single-Cycle Stall Bubble Assertion
   * Branch Redirect x Flush of IF/ID and ID/EX registers
   * JALR Register Dependency x Forwarding to Target Computation
3. **Bus Subsystem Cross-Coverage**:
   * Master Request x Slave Selection (DMEM, UART, SPI, Timer, INTC)
   * Transaction Type (Read / Write) x Byte Enable Combinations (4'b0001, 4'b0011, 4'b1111, etc.)
   * Unmapped Address Access x Error Response (`bus_err == 1`)
   * Peripheral Read / Write x Wait-State Delay Insertion
4. **Peripheral Functional Coverage**:
   * UART Baud Rate Divisors, FIFO Full / Empty / Overflow conditions
   * SPI Modes (0, 1, 2, 3), 8/16/32-bit transfer widths, 4 chip-select channels
   * Timer 64-bit counter rollover, compare match, and IRQ generation
   * Interrupt Controller pending mask, priority resolution, and W1C acknowledgment
