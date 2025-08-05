module top(input clk);
wire EN_n,FlushD,zero,StallF,StallD,FlushE;
wire [31:0] PCF,pcNext,RD,PCPlus4F,InstrD,PCD,PCPlus4D,RD1,RD2,ALUResultE,PCTargetE,ResultW,WriteDataE,RD1E,RD2E;
wire MemWriteD,ALUSrcD,RegWriteD,BranchD,JumpD;
wire [2:0] ALUControlD,ALUControlE;
wire [1:0] ImmSrcD,ResultSrcD,ResultSrcE;
wire RegWriteE,MemWriteE,JumpE,BranchE,ALUSrcE,PCSrcE;
wire [31:0] PCE,ImmExtE,PCPlus4E,ImmExtD,srcAE,srcBE,ReadDataM;
wire [4:0] Rs1E,Rs2E,RdE;
wire RegWriteM,MemWriteM;
wire [1:0] ResultSrcM;
wire [31:0] ALUResultM,WriteDataM,PCPlus4M;
wire [4:0] RdM;
wire RegWriteW;
wire [1:0] ResultSrcW;
wire [31:0] ALUResultW,ReadDataW,PCPlus4W;
wire [4:0] RdW;
wire [1:0] ForwardAE,ForwardBE;

    //!pc register
    PC pc_reg(clk,StallF,pcNext,PCF);
    //! instruction memory
    instruction_mem instructionMem(PCF,RD);

    ALU_pc ALUpc_unit(PCF,PCPlus4F);
    //!Decode register
    DecodeReg DecodeReg_unit(RD,PCF,PCPlus4F,clk,FlushD,StallD,InstrD,PCD,PCPlus4D);

    //!Control unit
    control_unit controlUnit(InstrD[6:0],InstrD[14:12],InstrD[30],zero,ResultSrcD,ImmSrcD,
    MemWriteD,ALUSrcD,RegWriteD,BranchD,JumpD,ALUControlD);
    //!Register file
    RegFeile RegFeile_unit(InstrD[19:15],InstrD[24:20],RdW,ResultW,clk,RegWriteW,RD1,RD2);
    //!Execute Register
    ExecuteReg ExecuteReg_unit(
     clk,FlushE,
     RegWriteD,MemWriteD,JumpD,BranchD,ALUSrcD,
     ResultSrcD,ALUControlD,
     PCD,ImmExtD,PCPlus4D,InstrD[19:15],InstrD[24:20],InstrD[11:7],RD1,RD2,
     RegWriteE,MemWriteE,JumpE,BranchE,ALUSrcE,
     ResultSrcE,ALUControlE,
     PCE,ImmExtE,PCPlus4E,
     Rs1E,Rs2E,RdE,RD1E,RD2E
    );

    //!Imm_Ext
    Imm_Ext ImmExt_unit(InstrD[31:7],ImmSrcD,ImmExtD); 

    //! Hazard unit
    assign PCSrcE = (zero & BranchE) | JumpE;
    HazardUnit Hazard_Unit(
    InstrD[19:15],InstrD[24:20],Rs1E,Rs2E,RdE,RdM,RdW,
    RegWriteW,ResultSrcE[0],PCSrcE,RegWriteM,
    StallF,StallD,FlushD,FlushE, ForwardAE,ForwardBE);

    //!main Alu 
    main_ALU mainALU_unit(srcAE,srcBE,ALUControlE,zero,ALUResultE);

    ALU_PcTarget ALUPcTarget(PCE,ImmExtE,PCTargetE);

    //!Memory Register
    MemoryReg MemoryReg_unit(clk,RegWriteE,MemWriteE,
     ResultSrcE,ALUResultE,WriteDataE,PCPlus4E,
     RdE,RegWriteM,MemWriteM, ResultSrcM,
    ALUResultM,WriteDataM,PCPlus4M,RdM);

    //! Data memory
    data_mem dataMem_unit(ALUResultM,WriteDataM,clk,MemWriteM,ReadDataM);

    //!WriteBack Register
    WriteBackReg WriteBackReg_unit(clk,RegWriteM,
     ResultSrcM,ALUResultM,ReadDataM,PCPlus4M,RdM,
     RegWriteW,ResultSrcW,ALUResultW,ReadDataW,PCPlus4W,RdW
    );

    mux3_1 srcA_mux(RD1E,ResultW,ALUResultM,ForwardAE,srcAE),
           ForwardB_mux(RD2E,ResultW,ALUResultM,ForwardBE,WriteDataE),
           Result_mux(ALUResultW,ReadDataW,PCPlus4W,ResultSrcW,ResultW);
   mux2_1 srcB_mux(WriteDataE,ImmExtE,ALUSrcE,srcBE);
   mux2_1 PC_mux(PCPlus4F,PCTargetE,PCSrcE,pcNext);

    
endmodule