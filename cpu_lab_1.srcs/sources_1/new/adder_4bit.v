`timescale 1ns / 1ps

module adder_4bit(
    input [3:0] A,
    input [3:0] B,
    output [3:0] Sum,
    output CarryOut
    );
    assign {CarryOut, Sum} = A + B;
endmodule