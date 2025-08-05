module Imm_Ext(input [31:7] instr,input [1:0] ImmSrc,output reg [31:0] ImmExtOut);
    always@(*) begin
        case(ImmSrc)
        2'b00: ImmExtOut = {{20{instr[31]}},instr[31:20]} ; //I
        2'b01: ImmExtOut = {{20{instr[31]}},instr[31:25],instr[11:7]} ; //s
        2'b10: ImmExtOut = {{20{instr[31]}},instr[7],instr[30:25],instr[11:8],1'b0}; //B
        2'b11: ImmExtOut = {{12{instr[31]}}, instr[19:12], instr[20], instr[30:21], 1'b0}; //J
    endcase
    end
endmodule