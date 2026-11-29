# RTL Source Manifest for Yosys Synthesis (rv32i_soc_top)
# Order: Sub-modules before higher-level wrappers

# 1. CPU Core Sub-modules
rtl/core/pc_unit.sv
rtl/core/if_id_reg.sv
rtl/core/instruction_decoder.sv
rtl/core/immediate_generator.sv
rtl/core/control_unit.sv
rtl/core/register_file.sv
rtl/core/id_ex_reg.sv
rtl/core/alu.sv
rtl/core/ex_mem_reg.sv
rtl/core/load_store_unit.sv
rtl/core/mem_wb_reg.sv
rtl/core/hazard_unit.sv
rtl/core/forwarding_unit.sv
rtl/core/cpu_core.sv

# 2. Memory Subsystem
rtl/memory/instruction_memory.sv
rtl/memory/data_memory.sv

# 3. Bus Interconnect
rtl/bus/bus_interconnect.sv

# 4. Peripherals
rtl/peripherals/uart_controller.sv
rtl/peripherals/spi_master.sv
rtl/peripherals/timer.sv
rtl/peripherals/interrupt_controller.sv

# 5. Top-Level SoC
rtl/top/rv32i_soc_top.sv
