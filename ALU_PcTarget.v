module ALU_PcTarget(input [31:0] pc,ImmExt,output [31:0] pcTarget);
    assign pcTarget = pc + ImmExt;
endmodule