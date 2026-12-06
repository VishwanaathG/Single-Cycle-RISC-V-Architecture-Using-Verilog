`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.09.2026 23:48:07
// Design Name: 
// Module Name: instruction_tb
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


module instruction_tb(

    );
    `timescale 1ns / 1ps

    
    reg [31:0] A;
    reg rst;
    wire [31:0] RD;
    
    instruction uut (
        .A(A),
        .rst(rst),
        .RD(RD)
    );
    
    initial
    begin
        // Initialize instruction memory
        uut.Mem[0] = 32'h00500093;
        uut.Mem[1] = 32'h00A00113;
        uut.Mem[2] = 32'h002081B3;
        uut.Mem[3] = 32'h00302023;
    
        // Reset
        rst = 0;
        A = 32'd0;
        #10;
    
        // Normal operation
        rst = 1;
    
        A = 32'd0;
        #10;
    
        A = 32'd4;
        #10;
    
        A = 32'd8;
        #10;
    
        A = 32'd12;
        #10;
    
        $finish;
    end
    
    initial
    begin
        $monitor("Time=%0t | rst=%b | Address=%d | Instruction=%h",
                 $time, rst, A, RD);
    end
    
    
endmodule
