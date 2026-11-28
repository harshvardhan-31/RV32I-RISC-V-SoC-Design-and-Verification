`timescale 1ns / 1ps

/**
 * Testbench: tb_differential
 * Description: Emits JSON retirement trace records at WB stage for comparison against Spike.
 */

module tb_differential;

    logic        clk_i;
    logic        rst_ni;

    // Peripherals
    logic        uart_rx_i;
    logic        uart_tx_o;
    logic        spi_sclk_o;
    logic        spi_mosi_o;
    logic        spi_miso_i;
    logic [3:0]  spi_cs_n_o;
    logic [3:0]  ext_irq_i;
    logic        irq_o;

    integer      trace_fd;
    integer      cycle_count;
    string       hex_file;
    string       trace_file;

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

        if (!$value$plusargs("HEX_FILE=%s", hex_file)) hex_file = "programs/hex/diff_test.hex";
        if (!$value$plusargs("TRACE_FILE=%s", trace_file)) trace_file = "reports/verification/phase5/iss/dut_trace.json";

        trace_fd = $fopen(trace_file, "w");
        #40;
        rst_ni = 1'b1;
    end

    // Monitor Instruction Retirement at WB Stage
    always @(posedge clk_i) begin
        if (rst_ni) begin
            cycle_count <= cycle_count + 1;

            // When WB stage commits an instruction
            if (dut.u_core.wb_reg_write_i && dut.u_core.wb_rd_i != 5'd0) begin
                $fdisplay(trace_fd, "{\"cycle\": %0d, \"pc\": \"0x%08h\", \"instr\": \"0x%08h\", \"rd\": %0d, \"rd_data\": \"0x%08h\", \"reg_write\": true, \"mem_write\": %s, \"mem_addr\": \"0x%08h\", \"mem_data\": \"0x%08h\"}",
                    cycle_count,
                    dut.u_core.mem_wb_pc_q,
                    dut.u_core.mem_wb_instr_q,
                    dut.u_core.wb_rd_i,
                    dut.u_core.wb_result_i,
                    dut.u_core.ex_mem_mem_write_q ? "true" : "false",
                    dut.u_core.ex_mem_alu_result_q,
                    dut.u_core.ex_mem_rs2_data_q
                );
            end

            // Terminate after 20000 cycles or on self-loop
            if (dut.u_core.if_id_pc_q == dut.u_core.pc_q && cycle_count > 100) begin
                $display("[TB_DIFF] Execution self-loop reached at PC=0x%08h", dut.u_core.pc_q);
                $fclose(trace_fd);
                $finish;
            end
            if (cycle_count >= 20000) begin
                $fclose(trace_fd);
                $finish;
            end
        end
    end

endmodule
