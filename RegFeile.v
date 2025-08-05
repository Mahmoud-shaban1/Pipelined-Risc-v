module RegFeile(
    input [4:0] A1,A2,A3,
    input [31:0] WD3,
    input CLK,WE3,
    output [31:0] RD1,RD2
);

reg [31:0] regFile [0:31];

assign RD1 = (A1==0)? 0:regFile[A1];
assign RD2 = (A2 ==0)?0:regFile[A2];
always @(negedge CLK) begin
    if(WE3)
        regFile[A3] <= WD3;
end

endmodule