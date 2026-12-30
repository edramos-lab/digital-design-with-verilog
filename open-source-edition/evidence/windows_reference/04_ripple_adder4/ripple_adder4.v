`timescale 1ns/1ps
module ripple_adder4 (
    input wire [3:0] a, b,
    input wire cin,
    output wire [3:0] sum,
    output wire cout
);
    wire [4:0] c;
    assign c[0]=cin;
    assign cout=c[4];
    genvar g;
    generate
        for(g=0;g<4;g=g+1) begin: stage
             full_adder fa(.a(a[g]),.b(b[g]),.cin(c[g]),
                           .sum(sum[g]),.cout(c[g+1]));
        end
    endgenerate
endmodule
