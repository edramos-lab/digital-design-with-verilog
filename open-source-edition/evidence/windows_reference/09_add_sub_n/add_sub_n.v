`timescale 1ns/1ps
module add_sub_n #(parameter N=4) (
    input wire [N-1:0] a,b,
    input wire sub,
    output wire [N-1:0] result,
    output wire cout
);
    wire [N-1:0] operand_b;
    wire [N:0] c;
    assign operand_b = b ^ {N{sub}};
    assign c[0]=sub;
    assign cout=c[N];
    genvar g;
    generate
        for(g=0;g<N;g=g+1) begin: stage
             full_adder fa(.a(a[g]),.b(operand_b[g]),.cin(c[g]),
                           .sum(result[g]),.cout(c[g+1]));
        end
    endgenerate
endmodule
