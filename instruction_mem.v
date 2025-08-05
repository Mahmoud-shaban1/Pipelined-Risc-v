module instruction_mem(input [31:0] A, output [31:0] RD);
    reg [31:0] instMem [0:255];
    assign RD = instMem[A>>2]; //for word alignment
endmodule