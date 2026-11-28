# Coverage Exclusions and Justification

The following signals, branches, and states are formally excluded from 100% coverage closure:

## 1. Reset Transitions
* `rst_ni` active-to-inactive toggle: System active-low reset remains deasserted throughout functional execution; active-assertion toggles are only observed during cycle 0-2.

## 2. Unimplemented Privileged Encodings
* SYSTEM opcode funct3 values (`CSRRW`, `CSRRS`, `CSRRC`, `CSRRWI`, `CSRRSI`, `CSRRCI`): Formally deferred per `docs/phase5_scope_decisions.md`.
* Default branches for unsupported extension opcodes (Floating point, Vector, Compressed).

## 3. Peripheral Reserved Fields
* UART and SPI control register reserved bits (bits [31:16] and [15:8]).
* Interrupt Controller unused upper IRQ lines (sources 8-31 when 32-bit bus is read).
