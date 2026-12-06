`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.10.2026 00:02:38
// Design Name: 
// Module Name: register_tb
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


module register_tb(

    );
    
    reg clk;
    reg rst;
    reg WE3;
    
    reg [4:0] A1;
    reg [4:0] A2;
    reg [4:0] A3;
    
    reg [31:0] WD3;
    
    wire [31:0] RD1;
    wire [31:0] RD2;
    
    register_file uut (
        .clk(clk),
        .rst(rst),
        .WE3(WE3),
        .WD3(WD3),
        .A1(A1),
        .A2(A2),
        .A3(A3),
        .RD1(RD1),
        .RD2(RD2)
    );
    
    initial
    begin
        clk = 0;
        forever #5 clk = ~clk;
    end
    
    initial
    begin
        rst = 0;
        WE3 = 0;
        A1 = 0;
        A2 = 0;
        A3 = 0;
        WD3 = 0;
    
        #10;
    
        rst = 1;
    
        // Write 25 into register x5
        A3 = 5;
        WD3 = 32'd25;
        WE3 = 1;
    
        #10;
    
        // Stop writing
        WE3 = 0;
    
        // Read register x5
        A1 = 5;
        A2 = 5;
    
        #10;
    
        // Write 50 into register x10
        A3 = 10;
        WD3 = 32'd50;
        WE3 = 1;
    
        #10;
    
        WE3 = 0;
    
        // Read register x10
        A1 = 10;
        A2 = 10;
    
        #10;
    
        $finish;
    end
    
    initial
    begin
        $monitor("Time=%0t | WE3=%b | A3=%d | WD3=%d | A1=%d | RD1=%d | A2=%d | RD2=%d",
                 $time, WE3, A3, WD3, A1, RD1, A2, RD2);
    end
    
    endmodule
