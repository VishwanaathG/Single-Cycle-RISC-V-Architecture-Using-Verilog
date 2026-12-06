`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.10.2026 18:24:09
// Design Name: 
// Module Name: PC_ADDER1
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


module PC_ADDER1(a,b,c);
    
        input [31:0]a,b;
        output [31:0]c;
    
        assign c = a + b;
        

endmodule
