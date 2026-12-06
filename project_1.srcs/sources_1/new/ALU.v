`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/23/2026 02:39:23 PM
// Design Name: 
// Module Name: ALU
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


module ALU(A,B,ALUControl,Result);
input [31:0] A,B;
input [1:0] ALUControl;
//outputs
output [31:0] Result;
wire [31:0] a_and_b;
wire [31:0] a_or_b;
wire [31:0] not_b;
wire [31:0] mux_1;
wire [31:0] sum;
wire [31:0] mux_2;
//logic
assign a_and_b=A&B;
assign a_or_b=A|B;
assign not_b=~B;
assign mux_1=(ALUControl[0]==1'b0)?B:not_b;
assign sum=A+mux_1+ALUControl[0];
assign mux_2=(ALUControl[1:0]==2'b00) ?sum:
              (ALUControl[1:0]==2'b01)?sum:
             (ALUControl[1:0]==2'b10)? a_and_b :a_or_b ;
assign Result=mux_2;
endmodule