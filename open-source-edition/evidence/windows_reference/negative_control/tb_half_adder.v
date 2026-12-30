`timescale 1ns/1ps
module tb_half_adder;
    integer checks = 0;
    integer errors = 0;
    reg a,b;
    wire sum,carry;
    reg [1:0] expected;
    integer i;
    half_adder dut(.a(a),.b(b),.sum(sum),.carry(carry));
    initial begin
`ifdef VCD
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_half_adder);
`endif
        for (i=0; i<4; i=i+1) begin
             {a,b}=i[1:0];
             #10;
             expected={1'b0,a}+{1'b0,b};
             checks=checks+1;
             if ({carry,sum} !== expected) begin
                  errors=errors+1;
                  $display("FAIL a=%b b=%b got=%b expected=%b",
                           a,b,{carry,sum},expected);
             end
        end
        if (errors == 0)
             $display("PASS tb_half_adder checks=%0d", checks);
        else
             $display("FAIL tb_half_adder errors=%0d checks=%0d", errors, checks);
        $finish;
    end
    // Independent watchdog catches a stalled test.
    initial begin
        #100000;
        $display("FAIL tb_half_adder watchdog");
        $finish;
    end
endmodule
