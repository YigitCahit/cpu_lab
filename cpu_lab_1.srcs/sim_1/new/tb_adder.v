`timescale 1ns / 1ps

module tb_adder;
    reg [3:0] A;
    reg [3:0] B;
    wire [3:0] Sum;
    wire CarryOut;
    adder_4bit uut (    .A(A), 
        .B(B), 
        .Sum(Sum), 
        .CarryOut(CarryOut)
    );

    initial begin
        A = 4'd3; B = 4'd2;
        #10;
        A = 4'd10; B = 4'd5;
        #10;
        A = 4'd15; B = 4'd1;
        #10;
        
     $finish;
    end

endmodule