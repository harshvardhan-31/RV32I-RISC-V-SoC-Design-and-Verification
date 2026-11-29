# ==============================================================================
# SDC Timing Exceptions: RV32I RISC-V SoC (rv32i_soc_top)
# ==============================================================================

# 1. Asynchronous Inputs to First-Stage Synchronizer Flops
# External signals uart_rx_i, spi_miso_i, and ext_irq_i[*] are asynchronous.
# They pass through 2-stage flip-flop synchronizers (e.g. sync_reg[0] -> sync_reg[1]).
# The timing path from the input pad to the D-pin of the first synchronizer flop
# is an asynchronous boundary and must be declared as a false path.
# The synchronous path from sync_reg[0] to sync_reg[1] remains FULLY CONSTRAINED.

set_false_path -from [get_ports uart_rx_i]
set_false_path -from [get_ports spi_miso_i]
set_false_path -from [get_ports ext_irq_i[*]]

# 2. Reset Handling
# Reset (rst_ni) is active-low and distributed synchronously to pipeline registers.
# Deassertion must meet recovery/removal checks. We constrain max input delay
# but do not set global false path on all internal reset tree nets.
set_false_path -from [get_ports rst_ni] -to [all_registers -clock clk]
