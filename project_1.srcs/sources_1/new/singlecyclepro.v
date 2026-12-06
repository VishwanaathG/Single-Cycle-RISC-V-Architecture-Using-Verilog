`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.10.2026 15:28:37
// Design Name: 
// Module Name: singlecyclepro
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


module singlecyclepro(
        input clk
       , input rst);
    
    
   
        // Internal wires
      
        wire [31:0] PC_Top;
        wire [31:0] PC_Next;
        wire [31:0] RD_Instr;
    
        wire [31:0] RD1_Top;
        wire [31:0] RD2_Top;
    
        wire [31:0] Imm_Ext_Top;
       
    
        wire [31:0] ALUResult;
        wire [31:0] ReadData;
        wire [31:0] Result,PCPLUS4;
    
        wire [31:0] PCPlus4;
    
        wire RegWrite;
        wire MemWrite;
        wire ALUSrc;
        wire ResultSrc;
    
        wire [1:0] ImmSrc;
        wire [1:0] ALUOp;
    
        wire [2:0] ALUControl_Decoder;
    
        // Your current ALU uses only 2 bits
        wire [1:0] ALUControl_ALU;
    
    
      
        // 1. PROGRAM COUNTER
      
        program_count PC (
            .clk(clk),
            .rst(rst),
            .PC(PC_Top),
            .PC_Next(PCPLUS4)
        );
    
    
     PC_ADDER1 PC_ADDER(
     .a(PC_Top),
     .b(32'd4),
     .c(PCPLUS4)
     );
       
        // 3. INSTRUCTION MEMORY
       
        instruction Instruction_Memory (
            .A(PC_Top),
            .rst(rst),
            .RD(RD_Instr)
        );
    
    
   
        // 4. REGISTER FILE
     
    
        register_file Register_File (
            .clk(clk),
            .rst(rst),
    
            .WE3(RegWrite),
            .WD3(ReadData),
    
            .A1(RD_Instr[19:15]),
            .A2(RD_Instr[24:20]),
            .A3(RD_Instr[11:7]),
    
            .RD1(RD1_Top),
            .RD2(RD2_Top)
        );
    
    
        // 5. IMMEDIATE EXTENSION
      
        single_extend Sign_Extend (
            .In(RD_Instr),
            .Imm_Ext(Imm_Ext_Top)
        );
    
    
        
    
    
        // 7. ALU
       
    
        ALU_FLAGG ALU (
            .A(RD1_Top),
            .B(Imm_Ext_Top),
            .ALUControl(ALUControl_Decoder),
            .Result(ALUResult),
            .V(),
            .C(),
            .Z(),
            .N()
        );
    
    
               // 8. MAIN DECODER
        
        MAINDECODER Main_Decoder (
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
    
    
        // 9. ALU DECODER
       
    
        ALUDECODER ALU_Decoder (
            .ALUOp(ALUOp),
            .funct3(RD_Instr[14:12]),
            .funct7(RD_Instr[30]),
            .op5(RD_Instr[5]),
            .ALUControl(ALUControl_Decoder)
        );
    
    
      
        // 10. DATA MEMORY
        
    
        data_memory Data_Memory (
            .clk(clk),
            .rst(rst),
    
            .WE(MemWrite),
    
            .WD(RD2_Top),
            .A(ALUResult),
            .RD(ReadData)
        );
    
    
   
endmodule
