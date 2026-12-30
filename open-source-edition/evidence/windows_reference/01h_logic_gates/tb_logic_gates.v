`timescale 1ns/1ps
module tb_logic_gates;
    reg a,b;
    wire y_and,y_or,y_not,y_nand,y_nor,y_xor,y_xnor;
    wire [6:0] actual={y_and,y_or,y_not,y_nand,y_nor,y_xor,y_xnor};
    reg [6:0] expected [0:3];
    integer i,checks=0,errors=0;
    logic_gates dut(a,b,y_and,y_or,y_not,y_nand,y_nor,y_xor,y_xnor);
    initial begin
`ifdef VCD
        $dumpfile("wave.vcd"); $dumpvars(0,tb_logic_gates);
`endif
        expected[0]=7'b0011101; expected[1]=7'b0111010;
        expected[2]=7'b0101010; expected[3]=7'b1100001;
        for(i=0;i<4;i=i+1) begin
             {a,b}=i[1:0]; #10; checks=checks+1;
             if(actual !== expected[i]) begin
                 errors=errors+1;
                 $display("FAIL vector=%0d actual=%b expected=%b",
                          i,actual,expected[i]);
             end
        end
        if(errors==0) $display("PASS tb_logic_gates checks=%0d",checks);
        else $display("FAIL tb_logic_gates errors=%0d checks=%0d",
                       errors,checks);
        $finish;
    end
endmodule
