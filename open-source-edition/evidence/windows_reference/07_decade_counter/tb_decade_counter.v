`timescale 1ns/1ps
module tb_decade_counter;
    integer checks = 0;
    integer errors = 0;
    reg clk,rst,en;
    wire [3:0] count;
    wire tick;
    integer i;
    decade_counter dut(clk,rst,en,count,tick);
    task step;
        input r,e;
        input [3:0] want;
        input pulse;
        begin
             rst=r; en=e; #5; clk=1; #1;
             checks=checks+1;
             if ({tick,count} !== {pulse,want}) begin
                 errors=errors+1;
                 $display("FAIL tick=%b count=%d want=%b/%d",
                          tick,count,pulse,want);
             end
             #4; clk=0;
        end
    endtask
    initial begin
`ifdef VCD
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_decade_counter);
`endif
        clk=0; rst=0; en=0;
        step(1,1,0,0);
        for(i=1;i<=9;i=i+1) step(0,1,i[3:0],0);
        step(0,0,9,0); // no pulse on hold at nine
        step(0,1,0,1); // rollover pulse
        step(0,0,0,0); // pulse cleared on next edge
        for(i=1;i<=10;i=i+1) step(0,1,(i%10),i==10);
        step(1,0,0,0);
        if (errors == 0)
             $display("PASS tb_decade_counter checks=%0d", checks);
        else
             $display("FAIL tb_decade_counter errors=%0d checks=%0d", errors, checks);
        $finish;
    end
    // Independent watchdog catches a stalled test.
    initial begin
        #100000;
        $display("FAIL tb_decade_counter watchdog");
        $finish;
    end
endmodule
