`timescale 1ns / 1ps

module single_cycle_tb;

reg clk,rst;
 
single_cycle uut(
    .clk(clk),
    .rst(rst)
); 


// Clock generation

initial
begin
    clk = 0;
    forever #5 clk = ~clk;
end


initial
begin

    rst = 0;

    // Initial register values

    uut.Register_File.Register[1] = 32'd10;
    uut.Register_File.Register[2] = 32'd6;


    // Instruction 1: ADD x3,x1,x2

    uut.Instruction_Memory.Mem[0] = 32'h002081B3;


    // Instruction 2: AND x4,x1,x2

    uut.Instruction_Memory.Mem[1] = 32'h0020F233;



    uut.Instruction_Memory.Mem[2] = 32'h0020E2B3;


    #12;
    rst = 1;


    
    #30;

    $display("--------------------------------");

    $display("ADD result x3 = %d",
             uut.Register_File.Register[3]);

    $display("AND result x4 = %d",
             uut.Register_File.Register[4]);

    $display("OR result x5 = %d",
             uut.Register_File.Register[5]);

    $display("--------------------------------");

    $finish;

end

endmodule