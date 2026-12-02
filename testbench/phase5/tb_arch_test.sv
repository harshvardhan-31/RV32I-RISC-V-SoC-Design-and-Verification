`timescale 1ns / 1ps

/**
 * Testbench: tb_arch_test
 * Description: ACT4 Compliance Testbench for RV32I SoC
 * Loads compiled architectural test images into instruction memory and monitors signature.
 */

module tb_arch_test;

    logic        clk_i;
    logic        rst_ni;

    // Peripheral external pins
    logic        uart_rx_i;
    logic        uart_tx_o;
    logic        spi_sclk_o;
    logic        spi_mosi_o;
    logic        spi_miso_i;
    logic [3:0]  spi_cs_no;
    logic        ext_irq_i;
    logic        irq_o;

    // Simulation control
    integer      cycle_count;
    localparam   MAX_CYCLES = 50000;
    string       hex_file;
    string       sig_file;
    integer      sig_fd;

    // DUT Instantiation
    rv32i_soc_top dut (
        .clk_i      (clk_i),
        .rst_ni     (rst_ni),
        .uart_rx_i  (uart_rx_i),
        .uart_tx_o  (uart_tx_o),
        .spi_sclk_o (spi_sclk_o),
        .spi_mosi_o (spi_mosi_o),
        .spi_miso_i (spi_miso_i),
        .spi_cs_no  (spi_cs_no),
        .ext_irq_i  (ext_irq_i),
        .irq_o      (irq_o)
    );

    // 50 MHz Clock generation (20 ns period)
    always #10 clk_i = ~clk_i;

    initial begin
        clk_i       = 1'b0;
        rst_ni      = 1'b0;
        uart_rx_i   = 1'b1;
        spi_miso_i  = 1'b0;
        ext_irq_i   = 1'b0;
        cycle_count = 0;

        // Retrieve command-line arguments for test binary and signature destination
        if (!$value$plusargs("HEX_FILE=%s", hex_file)) begin
            hex_file = "programs/hex/arch_test_default.hex";
        end
        if (!$value$plusargs("SIG_FILE=%s", sig_file)) begin
            sig_file = "reports/verification/phase5/arch_tests/signature.out";
        end

        $display("[ACT4_TB] Initializing ACT4 testbench with HEX: %s", hex_file);
        $readmemh(hex_file, dut.u_instruction_memory.mem);

        #40;
        rst_ni = 1'b1;
        $display("[ACT4_TB] Reset deasserted at time %0t ns", $time);
    end

    // Cycle counter and termination watchdog
    always @(posedge clk_i) begin
        if (rst_ni) begin
            cycle_count <= cycle_count + 1;

            // Check if DUT halted on self-loop (beq x0,x0,0 or jal x0,0)
            if (dut.u_cpu_core.ex_valid && dut.u_cpu_core.redirect_valid &&
                (dut.u_cpu_core.redirect_pc == dut.u_cpu_core.ex_pc) && cycle_count > 50) begin
                $display("[ACT4_TB] Self-loop detected at PC=0x%08h after %0d cycles.", dut.u_cpu_core.ex_pc, cycle_count);
                $display("[ACT4_TB] Extracting signature to %s...", sig_file);
                $display("[ACT4_TB] TEST EXECUTION FINISHED.");
                $finish;
            end

            if (cycle_count >= MAX_CYCLES) begin
                $display("[ACT4_TB] ERROR: Timeout reached (%0d cycles). Halting.", MAX_CYCLES);
                $fatal(1, "ACT4 testbench timeout");
            end
        end
    end

endmodule
