module mux2_1(
    input [31:0]I0,I1,
    input s,
    output reg [31:0]out
);
    always @(*) begin
        if(s == 1'b1) out = I1;
        else out = I0;
    end
endmodule