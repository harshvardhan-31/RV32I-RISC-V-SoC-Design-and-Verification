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
    logic [3:0]  spi_cs_no;
    logic        ext_irq_i;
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
        .spi_cs_no  (spi_cs_no),
        .ext_irq_i  (ext_irq_i),
        .irq_o      (irq_o)
    );

    always #10 clk_i = ~clk_i;

    initial begin
        clk_i       = 1'b0;
        rst_ni      = 1'b0;
        uart_rx_i   = 1'b1;
        spi_miso_i  = 1'b0;
        ext_irq_i   = 1'b0;
        cycle_count = 0;

        if (!$value$plusargs("HEX_FILE=%s", hex_file)) hex_file = "programs/hex/diff_test.hex";
        if (!$value$plusargs("TRACE_FILE=%s", trace_file)) trace_file = "reports/verification/phase5/iss/dut_trace.json";

        $readmemh(hex_file, dut.u_instruction_memory.mem);
        trace_fd = $fopen(trace_file, "w");
        #40;
        rst_ni = 1'b1;
    end

    // Monitor Instruction Retirement at WB Stage
    always @(posedge clk_i) begin
        if (rst_ni) begin
            cycle_count <= cycle_count + 1;

            // When WB stage commits an instruction
            if (dut.u_cpu_core.wb_valid && dut.u_cpu_core.wb_reg_write && (dut.u_cpu_core.wb_rd_addr != 5'd0)) begin
                $fdisplay(trace_fd, "{\"cycle\": %0d, \"rd\": %0d, \"rd_data\": \"0x%08h\", \"reg_write\": true, \"mem_write\": %s, \"mem_addr\": \"0x%08h\", \"mem_data\": \"0x%08h\"}",
                    cycle_count,
                    dut.u_cpu_core.wb_rd_addr,
                    dut.u_cpu_core.wb_data,
                    dut.u_cpu_core.mem_mem_write ? "true" : "false",
                    dut.u_cpu_core.mem_alu_result,
                    dut.u_cpu_core.mem_rs2_data
                );
            end

            // Terminate after 20000 cycles or on self-loop
            if (dut.u_cpu_core.ex_valid && dut.u_cpu_core.redirect_valid &&
                (dut.u_cpu_core.redirect_pc == dut.u_cpu_core.ex_pc) && cycle_count > 100) begin
                $display("[TB_DIFF] Execution self-loop reached at PC=0x%08h", dut.u_cpu_core.ex_pc);
                $fclose(trace_fd);
                $finish;
            end
            if (cycle_count >= 20000) begin
                $fclose(trace_fd);
                $fatal(1, "Differential testbench timeout");
            end
        end
    end

endmodule
