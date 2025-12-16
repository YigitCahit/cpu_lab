`timescale 1ns / 1ps
module tb_simple_cpu;
    reg clk, rst, exec_en;
    reg [10:0] instruction;
    wire [3:0] debug_result;
    wire debug_zero;
    simple_cpu uut (
        .clk(clk), .rst(rst), .instruction(instruction), .exec_en(exec_en),
        .debug_result(debug_result), .debug_zero(debug_zero)
    );
    always #5 clk = ~clk;
    initial begin
        clk = 0; rst = 1; exec_en = 0; instruction = 0;
        #10;
        rst = 0;
        instruction = 11'b0_00_0101_0000; 
        exec_en = 1; #10;
        instruction = 11'b0_01_0010_0000; 
        exec_en = 1; #10;
        instruction = 11'b1_10_00_01_00_00; 
        exec_en = 1; #10;
        instruction = 11'b1_11_10_01_00_01; 
        exec_en = 1; #10;
        exec_en = 0;
        #20;
        $finish;
    end
endmodule