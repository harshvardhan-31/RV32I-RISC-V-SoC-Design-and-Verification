# Phase 5 Constrained-Random Verification

## 1. Purpose and Architecture
Directed tests provide targeted coverage for known boundary conditions, but constrained-random instruction generation is essential for discovering unexpected pipeline interactions, corner-case forwarding sequences, and complex memory collision hazards.

The constrained-random generator (`verification/random/random_program_generator.py`) generates valid, legal, synthesizable RISC-V assembly programs constrained by user parameters.

## 2. Generation Capabilities
* **Instruction Distribution**:
  * 40% Arithmetic & Logic (R-type, I-type)
  * 25% Memory Access (Loads & Stores with safe address offset calculation)
  * 20% Data Hazards (RAW back-to-back, EX/MEM forwarding, MEM/WB forwarding, load-use bubbles)
  * 15% Control Flow (Bounded forward and backward conditional branches, JAL, JALR)
* **Register Management**:
  * `x0`: Tested with read attempts (must remain 0) and discard writes.
  * `x1 - x31`: Randomized destination and source register selections.
  * `sp (x2)` and `gp (x3)`: Reserved as safe memory base pointers when generating load/store instructions.
* **Memory Safety Constraints**:
  * All generated load and store addresses are constrained within Data Memory (`0x1000_0000 - 0x1000_3FFC`) with natural 4-byte or 2-byte alignment.
  * Peripheral MMIO ranges are excluded from random memory accesses to prevent unintentional hardware hangs.
* **Control Flow Safety**:
  * Forward branches jump to strictly valid target labels.
  * Backward branches include decrementing loop counter registers to ensure termination.
  * Watchdog timers (maximum 50,000 cycles) terminate simulation if a loop exceeds its bound.

## 3. Seed Reproducibility
Every test run is indexed by an integer seed:
```bash
python verification/random/random_program_generator.py --seed 42 --num-instr 500 --output test_42.s
```
A failure can be reproduced with zero variance by rerunning with the exact same seed.
