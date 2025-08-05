module ALU_decoder(
    input [1:0] ALU_op,
    input [2:0] func3,
    input op5,func7_5,
    output reg [2:0] ALU_ctl
);
    always @(*) begin
        case (ALU_op)
            2'b00:  ALU_ctl = 3'b000; //add => lw,sw
            2'b01:  ALU_ctl = 3'b001; // sub => beq
            2'b10: begin
                case(func3)
                3'b000: ALU_ctl = ({op5,func7_5} == 2'b11)?  3'b001  : 3'b000; //=> sub:add
                3'b010: ALU_ctl = 3'b101 ;//slt
                3'b110: ALU_ctl = 3'b011 ;//or 
                3'b111: ALU_ctl = 3'b010 ;//and 
                default : ALU_ctl =0;
        endcase
    end
            default : ALU_ctl =0;
        endcase
    end
endmodule