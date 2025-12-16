`timescale 1ns / 1ps

module tb_alu;
    reg [3:0] A, B;
    reg [1:0] Opcode;
    wire [3:0] Result;
    wire ZeroFlag;
    simple_alu uut (
        .A(A), .B(B), .Opcode(Opcode), .Result(Result), .ZeroFlag(ZeroFlag)
    );
    initial begin
        A = 3; B = 2; Opcode = 2'b00;
        #10;
        A = 5; B = 2; Opcode = 2'b01;
        #10;
        A = 4; B = 4; Opcode = 2'b01;
        #10;
        A = 4'b1100; B = 4'b1010; Opcode = 2'b10;
        #10;
        $finish;
    end
endmodule