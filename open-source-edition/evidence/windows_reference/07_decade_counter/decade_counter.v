`timescale 1ns/1ps
module decade_counter (
    input wire clk, rst, en,
    output reg [3:0] count,
    output reg tick
);
    always @(posedge clk) begin
        if (rst) begin
            count <= 4'd0;
            tick <= 1'b0;
        end else begin
            tick <= 1'b0;
            if (en) begin
                if (count == 4'd9) begin
                    count <= 4'd0;
                    tick <= 1'b1;
                end else count <= count + 4'd1;
            end
        end
    end
endmodule
