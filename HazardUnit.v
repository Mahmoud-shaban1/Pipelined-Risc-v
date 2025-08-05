module HazardUnit(
    input [4:0] Rs1D,Rs2D,Rs1E,Rs2E,RdE,RdM,RdW,
    input RegWriteW,ResultSrcE0,PCSrcE,RegWriteM,
    output  reg StallF,StallD,FlushD,FlushE,
    output reg [1:0] ForwardAE,ForwardBE
);
wire lwStall;
//in case lw instruction and we need the value wiil be get from memory wriiten back to regFile  in execution the next instruction 
// we should to stall until the value ew need get from memory 

assign lwStall = ResultSrcE0 & ((Rs1D == RdE) | (Rs2D == RdE));




    always @(*) begin
        //!Forward to solve data hazards when possible3:
        //in case RS1 == RdM or RdW  we need aresult in execution stage that not has been written back ro regFile 
        if ((Rs1E == RdM) && RegWriteM && (Rs1E != 0)) 
            ForwardAE = 2'b10;
        else if ((Rs1E == RdW) && RegWriteW && (Rs1E != 0)) 
            ForwardAE = 2'b01;
        else ForwardAE = 2'b00;
        //in case RS1 == RdM or RdW  we need aresult in execution stage that not has been written back ro regFile 
        if ((Rs2E == RdM) && RegWriteM && (Rs2E != 0)) 
            ForwardBE = 2'b10;
        else if ((Rs2E == RdW) && RegWriteW && (Rs2E != 0)) 
            ForwardBE = 2'b01;
        else ForwardBE = 2'b00;
        //!Stall when a load hazard occurs
        StallF =lwStall;
        StallD =lwStall;
        //!Flush when a branch is taken or a load introduces a bubble:
        FlushD = PCSrcE;
        FlushE = lwStall | PCSrcE;
    end
endmodule