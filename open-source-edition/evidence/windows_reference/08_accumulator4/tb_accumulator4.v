`timescale 1ns/1ps
module tb_accumulator4;
    integer checks = 0;
    integer errors = 0;
    reg clk,rst,en;
    reg [3:0] data;
    wire [3:0] total;
    wire carry;
    integer i,j;
    reg [4:0] refsum;
    accumulator4 dut(clk,rst,en,data,total,carry);
    task step;
        input r,e;
        input [3:0] x,want;
        input c;
        begin
            rst=r; en=e; data=x; #5; clk=1; #1;
            checks=checks+1;
            if ({carry,total} !== {c,want}) begin
                 errors=errors+1;
                 $display("FAIL total=%h carry=%b want=%h/%b",
                          total,carry,want,c);
            end
            #4; clk=0;
        end
    endtask
    initial begin
`ifdef VCD
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_accumulator4);
`endif
        clk=0; rst=0; en=0; data=0;
        step(1,1,15,0,0);
        step(0,1,7,7,0);
        step(0,1,8,15,0);
        step(0,0,9,15,0);
        step(0,1,1,0,1); // carry pulse
        step(0,0,12,0,0);
        step(0,1,15,15,0);
        step(0,1,15,14,1);
        step(1,1,5,0,0);
        // Exercise every combination of state and incoming data;
        // reset, seed the state, then add the operand.
        for (i=0;i<16;i=i+1)
           for (j=0;j<16;j=j+1) begin
             step(1,0,0,0,0);
             step(0,1,i[3:0],i[3:0],0);
             refsum=i+j;
             step(0,1,j[3:0],refsum[3:0],refsum[4]);
           end
        if (errors == 0)
             $display("PASS tb_accumulator4 checks=%0d", checks);
        else
             $display("FAIL tb_accumulator4 errors=%0d checks=%0d", errors, checks);
        $finish;
    end
    // Independent watchdog catches a stalled test.
    initial begin
        #100000;
        $display("FAIL tb_accumulator4 watchdog");
        $finish;
    end
endmodule
