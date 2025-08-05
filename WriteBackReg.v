module WriteBackReg(

    input clk,RegWriteM,
    input [1:0] ResultSrcM,
    input [31:0] ALUResultM,ReadDataM,PCPlus4M,
    input [4:0] RdM,
    output reg RegWriteW,
    output reg [1:0] ResultSrcW,
    output reg [31:0] ALUResultW,ReadDataW,PCPlus4W,
    output reg [4:0] RdW
);
    always @(posedge clk) begin
        RegWriteW <= RegWriteM;  ResultSrcW <= ResultSrcM; 
        ALUResultW <= ALUResultM; ReadDataW <= ReadDataM;
        PCPlus4W <= PCPlus4M; RdW <= RdM;

    end
endmodule