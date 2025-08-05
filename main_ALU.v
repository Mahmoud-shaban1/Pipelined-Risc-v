module main_ALU(
    input signed [31:0]   srcA,srcB,
    input [2:0] ALU_control,
    output zero,
    output signed [31:0] result
);
reg signed [31:0] temp;
    always@(*) begin
        case (ALU_control)
            3'b000: temp = srcA + srcB;  // add
            3'b001: temp = srcA - srcB;  //sub
            3'b010: temp = srcA & srcB;  //and
            3'b011: temp = srcA | srcB;  //or
            3'b101: temp = (srcA < srcB)? 1:0;  //slt 
            default: temp =0;
        endcase
    end
    //The Z (Zero) flag is asserted when all of the bits of Result are 0,
    assign zero = (result == 0);
    assign result = temp;
endmodule