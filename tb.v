`include "tlc.v"

module tb;

reg clk,rst;
wire [1:0]state;
wire [3:0]cnt;

tlc dut(clk,rst,state,cnt);

initial
begin
clk=0;
forever #5 clk=~clk;
end

initial
begin
rst=1;
#5;
rst=0;
#150;
rst=1;
#200;
rst=0;
end

initial
begin
#500 $finish;
end
endmodule

