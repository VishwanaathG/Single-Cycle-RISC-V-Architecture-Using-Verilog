`timescale 1ns / 1ps

module single_cycle(clk, rst);

input clk, rst;

wire [31:0] PC_Top, PC_Next, RD_Instr;
wire [31:0] RD1_Top, RD2_Top;
wire [31:0] ALUResult, Result;

wire RegWrite, MemWrite, ALUSrc, ResultSrc;
wire [1:0] ImmSrc, ALUOp;
wire [2:0] ALUControl_Top;

// Program Counter
program_count PC(
    .clk(clk),
    .rst(rst),
    .PC(PC_Top),
    .PC_Next(PC_Next)
);

// Next PC = PC + 4
assign PC_Next = PC_Top + 32'd4;

// Instruction Memory
instruction Instruction_Memory(
    .A(PC_Top),
    .rst(rst),
    .RD(RD_Instr)
);

// Register File
register_file Register_File(
    .clk(clk),
    .rst(rst),
    .WE3(RegWrite),
    .WD3(Result),
    .A1(RD_Instr[19:15]),
    .A2(RD_Instr[24:20]),
    .A3(RD_Instr[11:7]),
    .RD1(RD1_Top),
    .RD2(RD2_Top)
);

// Main Decoder
MAINDECODER Main_Decoder(
    .Op(RD_Instr[6:0]),
    .zero(1'b0),
    .RegWrite(RegWrite),
    .PCSrc(),
    .ImmSrc(ImmSrc),
    .ALUSrc(ALUSrc),
    .MemWrite(MemWrite),
    .ResultSrc(ResultSrc),
    .ALUOp(ALUOp)
);

// ALU Decoder
ALUDECODER ALU_Decoder(
    .ALUOp(ALUOp),
    .funct3(RD_Instr[14:12]),
    .funct7(RD_Instr[30]),
    .op5(RD_Instr[5]),
    .ALUControl(ALUControl_Top)
);

// ALU
ALU ALU_Unit(
    .A(RD1_Top),
    .B(RD2_Top),
    .ALUControl(ALUControl_Top),
    .Result(ALUResult)
);

// Write-back
assign Result = ALUResult;

endmodule