`timescale 1ns/1ps
module tb_full_adder;
    integer checks = 0;
    integer errors = 0;
    reg a,b,cin;
    wire sum,cout;
    reg [1:0] expected;
    integer i;
    full_adder dut(.a(a),.b(b),.cin(cin),.sum(sum),.cout(cout));
    initial begin
`ifdef VCD
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_full_adder);
`endif
        for (i=0; i<8; i=i+1) begin
             {a,b,cin}=i[2:0];
             #10;
             expected={1'b0,a}+{1'b0,b}+{1'b0,cin};
             checks=checks+1;
             if ({cout,sum} !== expected) begin
                  errors=errors+1;
                  $display("FAIL inputs=%b%b%b got=%b expected=%b",
                           a,b,cin,{cout,sum},expected);
             end
        end
        if (errors == 0)
             $display("PASS tb_full_adder checks=%0d", checks);
        else
             $display("FAIL tb_full_adder errors=%0d checks=%0d", errors, checks);
        $finish;
    end
    // Independent watchdog catches a stalled test.
    initial begin
        #100000;
        $display("FAIL tb_full_adder watchdog");
        $finish;
    end
endmodule
