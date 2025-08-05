module data_mem(
    input [31:0] A,WD,
    input CLK,WE,
    output [31:0] RD
);
    reg [31:0] dataMem [0:255];
    always @(posedge CLK) begin
        if(WE)
            dataMem[A>>2] <= WD; 
    end

    assign RD = dataMem[A>>2]; //for word alignment
endmodule