`timescale 1ns/1ps
module logic_gates (
    input wire a,b,
    output wire y_and,y_or,y_not,y_nand,y_nor,y_xor,y_xnor
);
    gate_and  g0(a,b,y_and);
    gate_or   g1(a,b,y_or);
    gate_not  g2(a,y_not);
    gate_nand g3(a,b,y_nand);
    gate_nor  g4(a,b,y_nor);
    gate_xor  g5(a,b,y_xor);
    gate_xnor g6(a,b,y_xnor);
endmodule
