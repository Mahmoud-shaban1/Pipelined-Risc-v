module control_unit(
    input [6:0] op,
    input [2:0] func3,
    input func7_5,zero,
    output  [1:0] ResultSrcD,ImmSrcD,
    output MemWriteD,ALUSrcD,RegWriteD,BranchD,jumpD,
    output [2:0] ALUControlD
);

wire Branch,jump;
wire [1:0] ALU_op;
    main_decoder u1(
        .op(op),
        .ResultSrc(ResultSrcD),
        .MemWrite(MemWriteD),
        .ALUSrc(ALUSrcD)
        ,.RegWrite(RegWriteD)
        ,.Branch(BranchD),
        .ImmSrc(ImmSrcD)
        ,.ALU_op(ALU_op)
        ,.jump(jumpD)
    );

    ALU_decoder u2(
        .ALU_op(ALU_op),
        .func3(func3),
        .op5(op[5]),
        .func7_5(func7_5),
        .ALU_ctl(ALUControlD)
    );

endmodule