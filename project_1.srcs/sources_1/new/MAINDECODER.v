module MAINDECODER(
    input  [6:0] Op,
    input        zero,

    output reg       RegWrite,
    output reg       PCSrc,
    output reg [1:0] ImmSrc,
    output reg       ALUSrc,
    output reg       MemWrite,
    output reg       ResultSrc,
    output reg [1:0] ALUOp
);

always @(*)
begin

    // Default values
    RegWrite = 1'b0;
    PCSrc    = 1'b0;
    ImmSrc   = 2'b00;
    ALUSrc   = 1'b0;
    MemWrite = 1'b0;
    ResultSrc = 1'b0;
    ALUOp     = 2'b00;

    case(Op)

        // ==========================================
        // LOAD : lw
        // Opcode = 0000011
        // ==========================================

        7'b0000011:
        begin
            RegWrite  = 1'b1;
            PCSrc     = 1'b0;
            ImmSrc    = 2'b00;
            ALUSrc    = 1'b1;
            MemWrite  = 1'b0;
            ResultSrc = 1'b1;
            ALUOp     = 2'b00;
        end


        // ==========================================
        // STORE : sw
        // Opcode = 0100011
        // ==========================================

        7'b0100011:
        begin
            RegWrite  = 1'b0;
            PCSrc     = 1'b0;
            ImmSrc    = 2'b01;
            ALUSrc    = 1'b1;
            MemWrite  = 1'b1;
            ResultSrc = 1'b0;
            ALUOp     = 2'b00;
        end


        // ==========================================
        // R-TYPE
        // Opcode = 0110011
        // ==========================================

        7'b0110011:
        begin
            RegWrite  = 1'b1;
            PCSrc     = 1'b0;
            ImmSrc    = 2'b00;
            ALUSrc    = 1'b0;
            MemWrite  = 1'b0;
            ResultSrc = 1'b0;
            ALUOp     = 2'b10;
        end


        // ==========================================
        // BRANCH : beq
        // Opcode = 1100011
        // ==========================================

        7'b1100011:
        begin
            RegWrite  = 1'b0;
            PCSrc     = zero;
            ImmSrc    = 2'b10;
            ALUSrc    = 1'b0;
            MemWrite  = 1'b0;
            ResultSrc = 1'b0;
            ALUOp     = 2'b01;
        end


        // ==========================================
        // DEFAULT
        // ==========================================

        default:
        begin
            RegWrite  = 1'b0;
            PCSrc     = 1'b0;
            ImmSrc    = 2'b00;
            ALUSrc    = 1'b0;
            MemWrite  = 1'b0;
            ResultSrc = 1'b0;
            ALUOp     = 2'b00;
        end

    endcase

end

endmodule