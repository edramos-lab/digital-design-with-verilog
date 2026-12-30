`timescale 1ns/1ps
module tb_gate_not;
    reg a;
    wire y;
    reg [1:0] expected = 2'b01;
    integer i, errors=0;
    gate_not dut(a,y);
    initial begin
`ifdef VCD
        $dumpfile("wave.vcd"); $dumpvars(0,tb_gate_not);
`endif
        for(i=0;i<2;i=i+1) begin
            a=i[0]; #10;
            if(y !== expected[i]) begin
                 errors=errors+1;
                 $display("FAIL vector=%0d got=%b",i,y);
            end
        end
        if(errors==0) $display("PASS tb_gate_not checks=2");
        else $display("FAIL tb_gate_not errors=%0d",errors);
        $finish;
    end
endmodule
