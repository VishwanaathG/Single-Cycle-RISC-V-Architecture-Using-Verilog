module instruction(A,rst,RD);

input [31:0] A;
input rst;
output [31:0] RD;

reg [31:0] Mem [0:1023];

initial
begin
    Mem[0] = 32'hFFC4A303;
    Mem[1] = 32'hFFC4A303;
    Mem[2] = 32'hFFC4A303;
    Mem[3] = 32'hFFC4A303;
    Mem[4] = 32'hFFC4A303;
    Mem[5] = 32'hFFC4A303;
end

assign RD = (rst == 1'b0) ? 32'h00000000 : Mem[A[31:2]];

endmodule