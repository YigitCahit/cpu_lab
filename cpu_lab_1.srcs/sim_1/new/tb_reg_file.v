`timescale 1ns / 1ps

module tb_reg_file;

    reg clk, rst, wen;
    reg [1:0] w_addr, r_addr_a, r_addr_b;
    reg [3:0] w_data;
    wire [3:0] r_data_a, r_data_b;

    register_file uut (
        .clk(clk), .rst(rst), .wen(wen),
        .w_addr(w_addr), .r_addr_a(r_addr_a), .r_addr_b(r_addr_b),
        .w_data(w_data), .r_data_a(r_data_a), .r_data_b(r_data_b)
    );
    always #5 clk = ~clk;

    initial begin
        clk = 0; rst = 1; wen = 0;
        #10;
        rst = 0;
        w_addr = 2'b00; w_data = 4'd7; wen = 1;
        #10;
        w_addr = 2'b01; w_data = 4'd3; wen = 1;
        #10;
        wen = 0; 
        r_addr_a = 2'b00; 
        r_addr_b = 2'b01;
        #10;
        r_addr_a = 2'b01;
        #10;
        $finish;
    end
endmodule