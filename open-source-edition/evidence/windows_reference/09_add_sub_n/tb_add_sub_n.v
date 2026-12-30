`timescale 1ns/1ps
module tb_add_sub_n;
    reg [3:0] a,b;
    reg sub;
    wire [3:0] result;
    wire cout;
    integer i,j,k,ref_value;
    integer checks=0,errors=0;
    reg [3:0] want;
    reg want_c;
    add_sub_n #(.N(4)) dut(a,b,sub,result,cout);
    initial begin
`ifdef VCD
        $dumpfile("wave.vcd");
        $dumpvars(0,tb_add_sub_n);
`endif
        for(k=0;k<2;k=k+1)
           for(i=0;i<16;i=i+1)
             for(j=0;j<16;j=j+1) begin
                 a=i[3:0]; b=j[3:0]; sub=k[0]; #10;
                 ref_value = sub ? i-j : i+j;
                 want = ref_value[3:0];
                 want_c = sub ? (i>=j) : (ref_value>=16);
                 checks=checks+1;
                 if ({cout,result} !== {want_c,want}) begin
                     errors=errors+1;
                     $display("FAIL a=%h b=%h sub=%b got=%h/%b",
                               a,b,sub,result,cout);
                 end
             end
        if(errors==0)
             $display("PASS tb_add_sub_n checks=%0d",checks);
        else
             $display("FAIL tb_add_sub_n errors=%0d checks=%0d",errors,checks);
        $finish;
    end
    initial begin
        #100000; $display("FAIL tb_add_sub_n watchdog"); $finish;
    end
endmodule
