`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.09.2026 16:12:49
// Design Name: 
// Module Name: ALU_TB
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



`timescale 1ns / 1ps
module ALU_TB();


    // Inputs
    reg [31:0] A;
    reg [31:0] B;
    reg [1:0] ALUControl;

    // Output
    wire [31:0] Result;

    // Instantiate the ALU
    ALU uut (
        .A(A),
        .B(B),
        .ALUControl(ALUControl),
        .Result(Result)
    );

    initial begin

        // Test 1: Addition
        A = 32'd10;
        B = 32'd20;
        ALUControl = 2'b00;
        #10;

        // Test 2: Subtraction
        A = 32'd20;
        B = 32'd10;
        ALUControl = 2'b01;
        #10;

        // Test 3: AND operation
        A = 32'd12;
        B = 32'd10;
        ALUControl = 2'b10;
        #10;

        // Test 4: OR operation
        A = 32'd12;
        B = 32'd10;
        ALUControl = 2'b11;
        #10;

        // Test 5: Addition with different values
        A = 32'd25;
        B = 32'd15;
        ALUControl = 2'b00;
        #10;

        // Test 6: Subtraction resulting in zero
        A = 32'd10;
        B = 32'd10;
        ALUControl = 2'b01;
        #10;

        $finish;

    end

endmodule
    
