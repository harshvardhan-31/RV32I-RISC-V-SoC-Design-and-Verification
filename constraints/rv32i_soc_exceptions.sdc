# ==============================================================================
# SDC Timing Exceptions: RV32I RISC-V SoC (rv32i_soc_top)
# ==============================================================================

# 1. Asynchronous Inputs to First-Stage Synchronizer Flops
# External signals uart_rx_i, spi_miso_i, and ext_irq_i are asynchronous.
# They pass through 2-stage flip-flop synchronizers (stage1 -> stage2) in rv32i_soc_top.
# The timing path from the input pad to the first synchronizer flop is an
# asynchronous boundary and is declared false path.
# The synchronous path from stage1 to stage2 remains FULLY CONSTRAINED.

set_false_path -from [get_ports uart_rx_i]
set_false_path -from [get_ports spi_miso_i]
set_false_path -from [get_ports ext_irq_i]

# 2. Reset Handling
# Reset (rst_ni) is active-low and distributed synchronously to all registers.
# Input delay is constrained in rv32i_soc.sdc; no false path is applied so
# synchronous reset setup/hold timing is fully checked.
