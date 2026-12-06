`timescale 1ns / 1ps

module single_cycle(clk,rst);

input clk,rst;

// Wires
wire [31:0] PC_Top;
wire [31:0] PC_Next;
wire [31:0] RD_Instr;

wire [31:0] RD1_Top;
wire [31:0] RD2_Top;

wire [31:0] ALUResult;
wire [31:0] Result;

wire RegWrite;
wire MemWrite;
wire ALUSrc;
wire ResultSrc;

wire [1:0] ImmSrc;
wire [1:0] ALUOp;

wire [2:0] ALUControl_Top;


// 1. Program Counter

program_count PC(
    .clk(clk),
    .rst(rst),
    .PC(PC_Top),
    .PC_Next(PC_Next)
);


// 2. PC + 4

assign PC_Next = PC_Top + 32'd4;


// 3. Instruction Memory

instruction Instruction_Memory(
    .A(PC_Top),
    .rst(rst),
    .RD(RD_Instr)
);


// 4. Register File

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


// 5. Main Decoder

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


// 6. ALU Decoder

ALUDECODER ALU_Decoder(
    .ALUOp(ALUOp),
    .funct3(RD_Instr[14:12]),
    .funct7(RD_Instr[30]),
    .op5(RD_Instr[5]),
    .ALUControl(ALUControl_Top)
);


// 7. ALU

ALU ALU_Unit(
    .A(RD1_Top),
    .B(RD2_Top),
    .ALUControl(ALUControl_Top),
    .Result(ALUResult)
);


// 8. Write Back

assign Result = ALUResult;

endmodule