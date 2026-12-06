`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.09.2026 22:49:40
// Design Name: 
// Module Name: ALU_FLAG_TB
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


module ALU_FLAG_TB();


    // Inputs
    reg [31:0] A;
    reg [31:0] B;
    reg [2:0] ALUControl;

    // Outputs
    wire [31:0] Result;
    wire Z;
    wire N;
    wire V;
    wire C;

    // Instantiate ALU
    ALU_FLAGG uut (
        .A(A),
        .B(B),
        .ALUControl(ALUControl),
        .Result(Result),
        .Z(Z),
        .N(N),
        .V(V),
        .C(C)
    );

    initial begin

        // ADD: 10 + 5 = 15
        A = 32'd10;
        B = 32'd5;
        ALUControl = 3'b000;
        #10;

        // SUB: 10 - 5 = 5
        A = 32'd10;
        B = 32'd5;
        ALUControl = 3'b001;
        #10;

        // AND: 10 & 5 = 0
        A = 32'd10;
        B = 32'd5;
        ALUControl = 3'b010;
        #10;

        // OR: 10 | 5 = 15
        A = 32'd10;
        B = 32'd5;
        ALUControl = 3'b011;
        #10;

        // SLT: 5 < 10 = 1
        A = 32'd5;
        B = 32'd10;
        ALUControl = 3'b101;
        #10;

        // Zero flag test: 10 - 10 = 0
        A = 32'd10;
        B = 32'd10;
        ALUControl = 3'b001;
        #10;

        // Negative result test: 5 - 10 = -5
        A = 32'd5;
        B = 32'd10;
        ALUControl = 3'b001;
        #10;

        // Carry test
        A = 32'hFFFFFFFF;
        B = 32'h00000001;
        ALUControl = 3'b000;
        #10;

        // Overflow test
        A = 32'h7FFFFFFF;
        B = 32'h00000001;
        ALUControl = 3'b000;
        #10;

        // Finish simulation
        $finish;

    end
endmodule
