module main_decoder(
    input [6:0] op,
    output reg [1:0] ResultSrc,
    output reg MemWrite,ALUSrc,RegWrite,Branch,jump,
    output reg [1:0] ImmSrc,ALU_op
);

always@(*) begin
    case (op)
    7'b0000011:begin RegWrite = 1'b1; ImmSrc = 2'b00; ALUSrc = 1'b1; MemWrite = 1'b0; ResultSrc = 1'b1; Branch = 1'b0; ALU_op = 2'b00; jump = 1'b0; end//lw 
    7'b0100011:begin RegWrite = 1'b0; ImmSrc = 2'b01; ALUSrc = 1'b1; MemWrite = 1'b1; ResultSrc = 1'bx; Branch = 1'b0; ALU_op = 2'b00;jump = 1'b0; end//sw 
    7'b0110011:begin RegWrite = 1'b1; ImmSrc = 2'bxx; ALUSrc = 1'b0; MemWrite = 1'b0; ResultSrc = 1'b0; Branch = 1'b0; ALU_op = 2'b10;jump = 1'b0; end//R-type 
    7'b1100011:begin RegWrite = 1'b0; ImmSrc = 2'b10; ALUSrc = 1'b0; MemWrite = 1'b0; ResultSrc = 1'bx; Branch = 1'b1; ALU_op = 2'b01;jump = 1'b0; end//beq 
    7'b0010011:begin RegWrite = 1'b1; ImmSrc = 2'b00; ALUSrc = 1'b1; MemWrite = 1'b0; ResultSrc = 1'b0; Branch = 1'b0; ALU_op = 2'b10;jump = 1'b0; end//addi
    7'b1101111:begin RegWrite = 1'b1; ImmSrc = 2'b11; ALUSrc = 1'bx; MemWrite = 1'b0; ResultSrc = 2'b10; Branch = 1'b0; ALU_op = 2'bxx;jump = 1'b1; end//Jal
    default : begin RegWrite = 1'bx; ImmSrc = 2'bxx; ALUSrc = 1'bx; MemWrite = 1'bx; ResultSrc = 1'bx; Branch = 1'bx; ALU_op = 2'bxx;jump = 1'bx; end
    endcase
end
endmodule