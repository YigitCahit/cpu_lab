`timescale 1ns / 1ps

module simple_alu(
    input [3:0] A,
    input [3:0] B,
    input [1:0] Opcode,
    output reg [3:0] Result,
    output reg ZeroFlag
    );
    always @(*) begin
        case(Opcode)
            2'b00: Result = A + B;
            2'b01: Result = A - B;
            2'b10: Result = A & B;
            2'b11: Result = A | B;
            default: Result = 4'b0000;
        endcase
        if (Result == 4'b0000)
            ZeroFlag = 1;
        else
            ZeroFlag = 0;
    end
endmodule