# SDC Timing Constraints Guide

## 1. Overview
The timing constraints for the RV32I SoC are defined in `rv32i_soc.sdc` and `rv32i_soc_exceptions.sdc` targeting the SkyWater SKY130 (130nm) process using the `sky130_fd_sc_hd` standard-cell library.

## 2. Clocking Strategy
* **Primary Clock**: `clk_i`
* **Exploratory Target**: 50.0 MHz (`CLK_PERIOD_NS = 20.0 ns`)
* **Relaxed P&R Target**: 40.0 MHz (`CLK_PERIOD_NS = 25.0 ns`)
* **Clock Uncertainty**:
  * Setup: `0.50 ns` (accommodates PLL jitter and on-chip variation)
  * Hold: `0.25 ns`
* **Clock Slew**: `0.20 ns`

## 3. I/O Budgeting
* **Input Delay**: 20% of clock period (`4.0 ns` max, `0.50 ns` min)
* **Output Delay**: 20% of clock period (`4.0 ns` max, `0.50 ns` min)
* **Driving Cell**: `sky130_fd_sc_hd__buf_2`
* **Output Load**: `20 fF` (0.020 pF) capacitive load representing external PCB trace and pin package.

## 4. Asynchronous Boundary Exceptions
The SoC contains 2-stage D-flip-flop synchronizers for asynchronous inputs:
* `uart_rx_i`: UART receive line
* `spi_miso_i`: SPI Master input
* `ext_irq_i[3:0]`: External interrupt requests

`rv32i_soc_exceptions.sdc` isolates the asynchronous boundary by cutting the timing path from the external package pad to the first synchronizer flip-flop (`set_false_path`), while preserving full timing closure on the internal synchronous path between synchronizer stage 1 and stage 2.
