# Coverage Exclusions and Technical Justification

1. `rst_ni` static high during simulation: Normal operation holds active-low reset deasserted (1'b1).
2. Reserved MMIO register fields: Upper unused bits in UART, SPI, and Timer registers.
3. Unimplemented CSR and Trap logic: Privileged architecture is deferred to a future extension.
