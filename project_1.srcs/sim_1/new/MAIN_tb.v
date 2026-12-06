`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.09.2026 14:45:54
// Design Name: 
// Module Name: MAIN_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module MAIN_tb();



    // Inputs
    reg [6:0] Op;
    reg zero;

    // Outputs
    wire RegWrite;
    wire PCSrc;
    wire [1:0] ImmSrc;
    wire ALUSrc;
    wire MemWrite;
    wire ResultSrc;
    wire [1:0] ALUOp;

    // Instantiate Main Decoder
    MAINDECODER uut (
        .Op(Op),
        .zero(zero),
        .RegWrite(RegWrite),
        .PCSrc(PCSrc),
        .ImmSrc(ImmSrc),
        .ALUSrc(ALUSrc),
        .MemWrite(MemWrite),
        .ResultSrc(ResultSrc),
        .ALUOp(ALUOp)
    );

    initial begin

        // Initial values
        Op = 7'b0000000;
        zero = 1'b0;

        #10;

        // --------------------------------
        // LOAD instruction
        // Opcode = 0000011
        // --------------------------------
        Op = 7'b0000011;
        zero = 1'b0;

        #10;

        // --------------------------------
        // STORE instruction
        // Opcode = 0100011
        // --------------------------------
        Op = 7'b0100011;
        zero = 1'b0;

        #10;

        // --------------------------------
        // R-TYPE instruction
        // Opcode = 0110011
        // --------------------------------
        Op = 7'b0110011;
        zero = 1'b0;

        #10;

        // --------------------------------
        // BRANCH instruction
        // Opcode = 1100011
        // zero = 0
        // Branch condition not satisfied
        // --------------------------------
        Op = 7'b1100011;
        zero = 1'b0;

        #10;

        // --------------------------------
        // BRANCH instruction
        // zero = 1
        // Branch condition satisfied
        // --------------------------------
        Op = 7'b1100011;
        zero = 1'b1;

        #10;

        // --------------------------------
        // Another branch test
        // zero = 0
        // --------------------------------
        Op = 7'b1100011;
        zero = 1'b0;

        #10;

        $finish;

    end


endmodule
