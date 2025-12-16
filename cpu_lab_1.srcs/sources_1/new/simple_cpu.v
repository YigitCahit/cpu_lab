`timescale 1ns / 1ps
module simple_cpu(
    input clk,
    input rst,
    input [10:0] instruction,
    input exec_en,
    output [3:0] debug_result,
    output debug_zero
    );
    reg wen, write_sel;
    reg [1:0] w_addr, r_addr_a, r_addr_b, opcode;
    reg [3:0] imm_data;
    wire [3:0] reg_a_out, reg_b_out, alu_out_wire, final_w_data;
    wire zero_flag_wire;
    always @(*) begin
        wen = 0;
        write_sel = 0;
        w_addr = 0;
        r_addr_a = 0;
        r_addr_b = 0;
        opcode = 0;
        imm_data = 0;
        if (exec_en) begin
            if (instruction[10] == 1'b0) begin
                write_sel = 0;
                w_addr = instruction[9:8];
                imm_data = instruction[7:4];
                wen = 1;
            end
            else begin
                write_sel = 1;
                w_addr = instruction[9:8];
                r_addr_a = instruction[7:6];
                r_addr_b = instruction[5:4];
                opcode = instruction[1:0];
                wen = 1;
            end
        end
    end
    assign final_w_data = (write_sel) ? alu_out_wire : imm_data;
    register_file inst_reg_file (
        .clk(clk), .rst(rst), .wen(wen),
        .w_addr(w_addr), .r_addr_a(r_addr_a), .r_addr_b(r_addr_b),
        .w_data(final_w_data),
        .r_data_a(reg_a_out), .r_data_b(reg_b_out)
    );
    simple_alu inst_alu (
        .A(reg_a_out), .B(reg_b_out), .Opcode(opcode),
        .Result(alu_out_wire), .ZeroFlag(zero_flag_wire)
    );
    assign debug_result = alu_out_wire;
    assign debug_zero = zero_flag_wire;
endmodule
