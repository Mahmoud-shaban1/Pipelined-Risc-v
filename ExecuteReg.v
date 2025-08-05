module ExecuteReg(
    input clk,CLR,
    input RegWriteD,MemWriteD,JumpD,BranchD,ALUSrcD,
    input [1:0] ResultSrcD,
    input [2:0] ALUControlD,
    input [31:0] PCD,ImmExtD,PCPlus4D,
    input [4:0] Rs1D,Rs2D,RdD,
    input [31:0] RD1,RD2,
    output reg RegWriteE,MemWriteE,JumpE,BranchE,ALUSrcE,
    output reg [1:0] ResultSrcE,
    output reg [2:0] ALUControlE,
    output reg [31:0] PCE,ImmExtE,PCPlus4E,
    output reg [4:0] Rs1E,Rs2E,RdE,
    output reg [31:0]RD1E,RD2E
);

    always @(posedge clk)  begin
        if(CLR) begin
            RD1E <= 0; RD2E <= 0; PCE <= 0;ImmExtE <=0;Rs1E <= 0; Rs2E <= 0;RdE <= 0; PCPlus4E <= 0;
            RegWriteE <= 0; MemWriteE <= 0 ;JumpE <= 0 ;BranchE <= 0; ALUSrcE <= 0;
            ResultSrcE <= 0;  ALUControlE <= 0;
        end

        else begin
            RD1E <= RD1; RD2E <= RD2; PCE <= PCD; ImmExtE <=ImmExtD;
            Rs1E <= Rs1D; Rs2E <= Rs2D; RdE <= RdD;  PCPlus4E <= PCPlus4D;
            RegWriteE <= RegWriteD; MemWriteE <= MemWriteD ;JumpE <= JumpD ;BranchE <= BranchD; ALUSrcE <= ALUSrcD;
            ResultSrcE <= ResultSrcD;  ALUControlE <= ALUControlD; 
        end
    end
endmodule