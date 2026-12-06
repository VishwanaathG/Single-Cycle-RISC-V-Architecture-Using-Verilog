`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.09.2026 14:56:45
// Design Name: 
// Module Name: ALUDECODER_tb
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


module ALUDECODER_tb();

    // Inputs
    reg [1:0] ALUOp;
    reg [2:0] funct3;
    reg funct7;
    reg op5;

    // Output
    wire [2:0] ALUControl;

    // Instantiate ALU Decoder
    ALUDECODER uut (
        .ALUOp(ALUOp),
        .funct3(funct3),
        .funct7(funct7),
        .op5(op5),
        .ALUControl(ALUControl)
    );

    initial begin

        // Initial values
        ALUOp = 2'b00;
        funct3 = 3'b000;
        funct7 = 1'b0;
        op5 = 1'b0;

        #10;

        // --------------------------------
        // LOAD / STORE
        // ALUOp = 00
        // Expected ALUControl = 000
        // --------------------------------
        ALUOp = 2'b00;
        funct3 = 3'b000;
        funct7 = 1'b0;
        op5 = 1'b0;

        #10;

        // --------------------------------
        // BRANCH
        // ALUOp = 01
        // Expected ALUControl = 001
        // --------------------------------
        ALUOp = 2'b01;
        funct3 = 3'b000;
        funct7 = 1'b0;
        op5 = 1'b0;

        #10;

        // --------------------------------
        // R-TYPE ADD
        // ALUOp = 10
        // funct3 = 000
        // funct7 = 0
        // op5 = 0
        // Expected ALUControl = 000
        // --------------------------------
        ALUOp = 2'b10;
        funct3 = 3'b000;
        funct7 = 1'b0;
        op5 = 1'b0;

        #10;

        // --------------------------------
        // R-TYPE SUB
        // ALUOp = 10
        // funct3 = 000
        // funct7 = 1
        // op5 = 1
        // Expected ALUControl = 001
        // --------------------------------
        ALUOp = 2'b10;
        funct3 = 3'b000;
        funct7 = 1'b1;
        op5 = 1'b1;

        #10;

        // --------------------------------
        // SLT
        // funct3 = 010
        // Expected ALUControl = 101
        // --------------------------------
        ALUOp = 2'b10;
        funct3 = 3'b010;
        funct7 = 1'b0;
        op5 = 1'b0;

        #10;

        // --------------------------------
        // OR
        // funct3 = 110
        // Expected ALUControl = 011
        // --------------------------------
        ALUOp = 2'b10;
        funct3 = 3'b110;
        funct7 = 1'b0;
        op5 = 1'b0;

        #10;

        // --------------------------------
        // AND
        // funct3 = 111
        // Expected ALUControl = 010
        // --------------------------------
        ALUOp = 2'b10;
        funct3 = 3'b111;
        funct7 = 1'b0;
        op5 = 1'b0;

        #10;

        // --------------------------------
        // funct3 = 111
        // concatenation = 11
        // According to current code,
        // first funct3 == 111 condition
        // gives ALUControl = 010
        // --------------------------------
        ALUOp = 2'b10;
        funct3 = 3'b111;
        funct7 = 1'b1;
        op5 = 1'b1;

        #10;

        $finish;

    end


endmodule
