module mux3_1(
    input [31:0] I0,I1,I2,
    input [1:0] sel,
    output [31:0] out
);
    assign out = (sel[1])? I2 :(sel[0])? I1:I0;
endmodule