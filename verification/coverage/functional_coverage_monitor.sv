`timescale 1ns / 1ps

/**
 * Module: functional_coverage_monitor
 * Description: Monitors RV32I SoC execution and samples SystemVerilog covergroups for:
 *              - Instructions and opcodes
 *              - Hazard conditions and forwarding paths
 *              - Bus slave transactions and byte enables
 *              - Peripheral interrupts and status conditions
 */

module functional_coverage_monitor (
    input logic        clk_i,
    input logic        rst_ni,

    // CPU Pipeline Snoop Ports
    input logic [31:0] pc_if_i,
    input logic [31:0] instr_id_i,
    input logic [6:0]  opcode_id_i,
    input logic [2:0]  funct3_id_i,
    input logic [6:0]  funct7_id_i,
    input logic [1:0]  forward_a_ex_i,
    input logic [1:0]  forward_b_ex_i,
    input logic        stall_id_i,
    input logic        flush_ex_i,
    input logic        branch_taken_ex_i,

    // Bus Interconnect Snoop Ports
    input logic        bus_req_i,
    input logic [31:0] bus_addr_i,
    input logic        bus_we_i,
    input logic [3:0]  bus_be_i,
    input logic        bus_ready_i,
    input logic        bus_err_i,

    // Interrupt Snoop Ports (4 actual interrupt sources: UART, SPI, Timer, External)
    input logic [3:0]  irq_sources_i,
    input logic        irq_top_o
);

`ifndef VERILATOR
    // SystemVerilog Covergroups (Active in simulators supporting functional coverage)
    covergroup rv32i_instr_cg @(posedge clk_i);
        option.per_instance = 1;

        cp_opcode: coverpoint opcode_id_i {
            bins r_type   = {7'b0110011};
            bins i_type   = {7'b0010011};
            bins load     = {7'b0000011};
            bins store    = {7'b0100011};
            bins branch   = {7'b1100011};
            bins jal      = {7'b1101111};
            bins jalr     = {7'b1100111};
            bins lui      = {7'b0110111};
            bins auipc    = {7'b0010111};
            bins system   = {7'b1110011};
            bins fence    = {7'b0001111};
        }

        cp_forward_a: coverpoint forward_a_ex_i {
            bins no_fwd   = {2'b00};
            bins fwd_ex   = {2'b10};
            bins fwd_mem  = {2'b01};
        }

        cp_forward_b: coverpoint forward_b_ex_i {
            bins no_fwd   = {2'b00};
            bins fwd_ex   = {2'b10};
            bins fwd_mem  = {2'b01};
        }

        cp_stall: coverpoint stall_id_i {
            bins no_stall = {1'b0};
            bins stalled  = {1'b1};
        }

        cp_flush: coverpoint flush_ex_i {
            bins no_flush = {1'b0};
            bins flushed  = {1'b1};
        }

        // Cross coverage of instructions and forwarding
        cross cp_opcode, cp_forward_a;
        cross cp_opcode, cp_forward_b;
    endgroup

    covergroup bus_subsystem_cg @(posedge clk_i);
        option.per_instance = 1;

        cp_slave: coverpoint bus_addr_i[31:12] {
            bins dmem  = {20'h10000};
            bins uart  = {20'h20000};
            bins spi   = {20'h20001};
            bins timer = {20'h20002};
            bins intc  = {20'h20003};
            default = default;
        }

        cp_be: coverpoint bus_be_i {
            bins byte0 = {4'b0001};
            bins byte1 = {4'b0010};
            bins byte2 = {4'b0100};
            bins byte3 = {4'b1000};
            bins half0 = {4'b0011};
            bins half1 = {4'b1100};
            bins word  = {4'b1111};
        }

        cp_err: coverpoint bus_err_i {
            bins no_err = {1'b0};
            bins err    = {1'b1};
        }

        cross cp_slave, cp_be;
    endgroup

    rv32i_instr_cg   u_instr_cg;
    bus_subsystem_cg u_bus_cg;

    initial begin
        u_instr_cg = new();
        u_bus_cg   = new();
    end
`endif

    // Continuous event counters for environments without native covergroups
    integer unsigned instr_count;
    integer unsigned forward_ex_count;
    integer unsigned forward_mem_count;
    integer unsigned stall_count;
    integer unsigned flush_count;

    always_ff @(posedge clk_i or negedge rst_ni) begin
        if (!rst_ni) begin
            instr_count        <= 0;
            forward_ex_count   <= 0;
            forward_mem_count  <= 0;
            stall_count        <= 0;
            flush_count        <= 0;
        end else begin
            if (!stall_id_i) instr_count <= instr_count + 1;
            if (forward_a_ex_i == 2'b10 || forward_b_ex_i == 2'b10) forward_ex_count <= forward_ex_count + 1;
            if (forward_a_ex_i == 2'b01 || forward_b_ex_i == 2'b01) forward_mem_count <= forward_mem_count + 1;
            if (stall_id_i) stall_count <= stall_count + 1;
            if (flush_ex_i) flush_count <= flush_count + 1;
        end
    end

endmodule
