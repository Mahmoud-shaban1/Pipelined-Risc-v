module DecodeReg(
    input [31:0] RD,PCF,PCPlus4F,
    input clk,CLR,EN_n,
    output reg [31:0] InstrD,PCD,PCPlus4D
);
always @(posedge clk) begin
    if(CLR)begin
        InstrD <= 0;
        PCD <= 0;
        PCPlus4D <= 0;
    end

    else if(!EN_n) begin
        InstrD <= RD;
        PCD <= PCF;
        PCPlus4D <= PCPlus4F;
    end

end
endmodule