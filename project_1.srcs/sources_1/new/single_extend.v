`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.10.2026 17:47:06
// Design Name: 
// Module Name: single_extend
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


module single_extend(In,Imm_Ext);
    
        input [31:0]In;
        output [31:0]Imm_Ext;
    
        assign Imm_Ext = (In[31])?{{20{1'b1}},In[31:20]}:
                                    {{20{1'b0}},In[31:20]};
endmodule
