`timescale 1ns/1ps
module tb_dff_enable;
    integer checks = 0;
    integer errors = 0;
    reg clk,rst,en,d;
    wire q;
    dff_enable dut(clk,rst,en,d,q);
    task step;
        input r,e,x,want;
        begin
             rst=r; en=e; d=x;
             #5; clk=1; #1; // sample after NBA update
             checks=checks+1;
             if (q !== want) begin
                 errors=errors+1;
                 $display("FAIL q=%b expected=%b",q,want);
             end
             #4; clk=0;
        end
    endtask
    initial begin
`ifdef VCD
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_dff_enable);
`endif
        clk=0; rst=0; en=0; d=0;
        step(1,1,1,0); // reset overrides enable
        step(0,1,1,1); // capture one
        step(0,0,0,1); // hold
        step(0,1,0,0); // capture zero
        step(0,1,1,1);
        step(1,0,1,0);
        step(0,0,1,0);
        if (errors == 0)
             $display("PASS tb_dff_enable checks=%0d", checks);
        else
             $display("FAIL tb_dff_enable errors=%0d checks=%0d", errors, checks);
        $finish;
    end
    // Independent watchdog catches a stalled test.
    initial begin
        #100000;
        $display("FAIL tb_dff_enable watchdog");
        $finish;
    end
endmodule
