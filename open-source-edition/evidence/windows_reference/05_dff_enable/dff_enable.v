`timescale 1ns/1ps
module dff_enable (
    input wire clk, rst, en, d,
    output reg q
);
    always @(posedge clk) begin
        if (rst) q <= 1'b0;
        else if (en) q <= d;
    end
endmodule
