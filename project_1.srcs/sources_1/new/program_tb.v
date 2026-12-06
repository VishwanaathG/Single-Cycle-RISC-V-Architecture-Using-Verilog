`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.09.2026 23:41:24
// Design Name: 
// Module Name: program_tb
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


module program_tb();
    
    reg clk;
    reg rst;
    reg [31:0] PC_Next;
    wire [31:0] PC;
    
    program_count uut (
        .clk(clk),
        .rst(rst),
        .PC(PC),
        .PC_Next(PC_Next)
    );
    
    initial
    begin
        clk = 0;
        forever #5 clk = ~clk;
    end
    
    initial
    begin
        rst = 0;
        PC_Next = 32'd0;
    
        #10;
        rst = 1;
    
        PC_Next = 32'd4;
        #10;
    
        PC_Next = 32'd8;
        #10;
    
        PC_Next = 32'd12;
        #10;
    
        PC_Next = 32'd16;
        #10;
    
        $finish;
    end
    
    initial
    begin
        $monitor("Time=%0t | rst=%b | PC_Next=%d | PC=%d",
                 $time, rst, PC_Next, PC);
    end
    
    
endmodule
