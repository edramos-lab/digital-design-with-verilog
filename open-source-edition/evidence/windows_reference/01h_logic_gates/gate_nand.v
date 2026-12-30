`timescale 1ns/1ps
module gate_nand(input wire a,b, output wire y);
    assign y = ~(a & b);
endmodule
