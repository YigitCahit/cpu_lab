`timescale 1ns / 1ps

module register_file(
    input clk,
    input rst,
    input wen,
    input [1:0] w_addr,
    input [1:0] r_addr_a,
    input [1:0] r_addr_b,
    input [3:0] w_data,
    output [3:0] r_data_a,
    output [3:0] r_data_b
    );
    reg [3:0] registers [0:3];
    assign r_data_a = registers[r_addr_a];
    assign r_data_b = registers[r_addr_b];
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            registers[0] <= 4'b0000;
            registers[1] <= 4'b0000;
            registers[2] <= 4'b0000;
            registers[3] <= 4'b0000;
        end
        else if (wen) begin
            registers[w_addr] <= w_data;
        end
    end
endmodule