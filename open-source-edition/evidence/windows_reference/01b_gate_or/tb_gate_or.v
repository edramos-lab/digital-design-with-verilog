`timescale 1ns/1ps
module tb_gate_or;
    reg a,b;
    wire y;
    reg [3:0] expected = 4'b1110;
    integer i, errors=0;
    gate_or dut(a,b,y);
    initial begin
`ifdef VCD
        $dumpfile("wave.vcd"); $dumpvars(0,tb_gate_or);
`endif
        for(i=0;i<4;i=i+1) begin
             {a,b}=i[1:0]; #10;
             if(y !== expected[i]) begin
                 errors=errors+1;
                 $display("FAIL vector=%0d got=%b",i,y);
             end
        end
        if(errors==0) $display("PASS tb_gate_or checks=4");
        else $display("FAIL tb_gate_or errors=%0d",errors);
        $finish;
    end
endmodule
