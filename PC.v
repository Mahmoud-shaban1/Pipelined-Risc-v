module PC(input CLK,EN_n,input [31:0] pcNext,output reg [31:0]pc);
    always @(posedge CLK) 
        if(!EN_n)
            pc <= pcNext;

endmodule