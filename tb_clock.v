`timescale 1ns/1ps

module clock_tb;

reg clk,rst,enable;
wire [6:0]hr10,hr1,min10,min1,sec10,sec1;

topmodule uut (.clk(clk),.hr10(hr10),.hr1(hr1),.min10(min10),.min1(min1),.sec10(sec10),.sec1(sec1),.rst(rst),.enable(enable));

initial begin
    $dumpfile("clock.vcd");
    $dumpvars(0, clock_tb);
end
initial begin
      clk=0;
      forever #10 clk=~clk;
end
initial begin
    rst=1;enable=1;
    $monitor($time,"rst=%b.clk=%b,enable=%b,hr10=%b,hr1=%b,min10=%b,min1=%b,sec10=%b,sec1=%b",rst,clk,enable,hr10,hr1,min10,min1,sec10,sec1);


    #10 rst=0;enable=1;

    #4000000 rst=1;

    #20 $finish;
end

endmodule
