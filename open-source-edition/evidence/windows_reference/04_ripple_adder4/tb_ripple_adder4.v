`timescale 1ns/1ps
module tb_ripple_adder4;
    integer checks = 0;
    integer errors = 0;
    reg [3:0] a,b;
    reg cin;
    wire [3:0] sum;
    wire cout;
    reg [4:0] expected;
    integer i,j,k;
    ripple_adder4 dut(a,b,cin,sum,cout);
    initial begin
`ifdef VCD
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_ripple_adder4);
`endif
        for (i=0;i<16;i=i+1)
           for (j=0;j<16;j=j+1)
             for (k=0;k<2;k=k+1) begin
                 a=i[3:0]; b=j[3:0]; cin=k[0]; #10;
                 expected={1'b0,a}+{1'b0,b}+{4'b0,cin};
                 checks=checks+1;
                 if ({cout,sum} !== expected) begin
                     errors=errors+1;
                     $display("FAIL a=%h b=%h cin=%b",a,b,cin);
                 end
             end
        if (errors == 0)
             $display("PASS tb_ripple_adder4 checks=%0d", checks);
        else
             $display("FAIL tb_ripple_adder4 errors=%0d checks=%0d", errors, checks);
        $finish;
    end
    // Independent watchdog catches a stalled test.
    initial begin
        #100000;
        $display("FAIL tb_ripple_adder4 watchdog");
        $finish;
    end
endmodule
