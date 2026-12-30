`timescale 1ns/1ps
module tb_counter4;
    integer checks = 0;
    integer errors = 0;
    reg clk,rst,en;
    wire [3:0] count;
    integer i;
    counter4 dut(clk,rst,en,count);
    task step;
        input r,e;
        input [3:0] want;
        begin
             rst=r; en=e; #5; clk=1; #1;
             checks=checks+1;
             if (count !== want) begin
                 errors=errors+1;
                 $display("FAIL count=%h expected=%h",count,want);
             end
             #4; clk=0;
        end
    endtask
    initial begin
`ifdef VCD
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_counter4);
`endif
        clk=0; rst=0; en=0;
        step(1,1,0);
        for(i=1;i<=16;i=i+1) step(0,1,i[3:0]);
        step(0,0,0);
        step(0,1,1);
        step(0,0,1);
        step(1,0,0);
        if (errors == 0)
             $display("PASS tb_counter4 checks=%0d", checks);
        else
             $display("FAIL tb_counter4 errors=%0d checks=%0d", errors, checks);
        $finish;
    end
    // Independent watchdog catches a stalled test.
    initial begin
        #100000;
        $display("FAIL tb_counter4 watchdog");
        $finish;
    end
endmodule
