`timescale 1ns/1ps
module accumulator4 (
    input wire clk, rst, en,
    input wire [3:0] data,
    output reg [3:0] total,
    output reg carry
);
    wire [3:0] next_total;
    wire next_carry;
    ripple_adder4 adder(.a(total),.b(data),.cin(1'b0),
                        .sum(next_total),.cout(next_carry));
    always @(posedge clk) begin
        if (rst) begin
            total <= 4'd0;
            carry <= 1'b0;
        end else begin
            carry <= 1'b0;
            if (en) begin
                total <= next_total;
                carry <= next_carry;
            end
        end
    end
endmodule
