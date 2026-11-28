`timescale 1ns / 1ps

/**
 * Testbench: tb_random_regression
 * Description: Executes compiled random test sequences on rv32i_soc_top and checks termination.
 */

module tb_random_regression;

    logic        clk_i;
    logic        rst_ni;

    logic        uart_rx_i;
    logic        uart_tx_o;
    logic        spi_sclk_o;
    logic        spi_mosi_o;
    logic        spi_miso_i;
    logic [3:0]  spi_cs_n_o;
    logic [3:0]  ext_irq_i;
    logic        irq_o;

    integer      cycle_count;
    integer      seed;
    string       hex_file;

    // DUT Instantiation
    rv32i_soc_top dut (
        .clk_i      (clk_i),
        .rst_ni     (rst_ni),
        .uart_rx_i  (uart_rx_i),
        .uart_tx_o  (uart_tx_o),
        .spi_sclk_o (spi_sclk_o),
        .spi_mosi_o (spi_mosi_o),
        .spi_miso_i (spi_miso_i),
        .spi_cs_n_o (spi_cs_n_o),
        .ext_irq_i  (ext_irq_i),
        .irq_o      (irq_o)
    );

    always #10 clk_i = ~clk_i;

    initial begin
        clk_i       = 1'b0;
        rst_ni      = 1'b0;
        uart_rx_i   = 1'b1;
        spi_miso_i  = 1'b0;
        ext_irq_i   = 4'b0000;
        cycle_count = 0;

        if (!$value$plusargs("SEED=%d", seed)) seed = 101;
        if (!$value$plusargs("HEX_FILE=%s", hex_file)) hex_file = "programs/hex/rand_test.hex";

        $display("[RAND_TB] Running random regression for Seed: %0d", seed);
        #40;
        rst_ni = 1'b1;
    end

    always @(posedge clk_i) begin
        if (rst_ni) begin
            cycle_count <= cycle_count + 1;

            // Termination marker check: PC loop or max cycle count
            if (dut.u_core.if_id_pc_q == dut.u_core.pc_q && cycle_count > 100) begin
                $display("[RAND_TB] SUCCESS: Seed %0d reached termination PC=0x%08h after %0d cycles.", seed, dut.u_core.pc_q, cycle_count);
                $finish;
            end

            if (cycle_count >= 50000) begin
                $display("[RAND_TB] TIMEOUT: Seed %0d reached 50,000 cycle limit.", seed);
                $finish;
            end
        end
    end

endmodule
