`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/16/2025 01:44:16 PM
// Design Name: 
// Module Name: lab6_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

//problem 1 testbench
module p1_tb();
 
reg S,R,clk;  
wire [1:0]Q, Qn;    //bit 0 for latch, bit 1 for ff

SRLatch latch(.S(S), .R(R), .Q(Q[0]), .Qn(Qn[0]));
SRFF ff(.S(S), .R(R), .clk(clk), .Q(Q[1]), .Qn(Qn[1]));

initial begin
    clk = 0;
    {S,R} = 2'b00;
end
always #5 clk = ~clk;

initial begin
    {S,R} = 2'b01; #50;
    {S,R} = 2'b00; #50;
    {S,R} = 2'b10; #50;
    {S,R} = 2'b11; #50;
    $finish;
end
endmodule


//problem 2 testbench
module p2_tb();

reg D,clk,rst;
wire [1:0]Q;    //bit 0 for sync, 1 for async

DFFsynch sync(.D(D), .clk(clk), .rst(rst), .Q(Q[0]));
DFFasynch async(.D(D), .clk(clk), .rst(rst), .Q(Q[1]));

initial begin
    clk = 0;
    rst = 0;
    D = 0;
end
always #5 clk = ~clk;
always #($urandom_range(5, 10)) D = ~D;  //toggle D after random time

initial begin
    #10 rst = 1;    
    #53 rst = 0;    //asynchronous reset trigger
    #17 rst = 1;    
    #27 rst = 0;
    #30 $finish;
end
endmodule


//problem 3 testbench
module p3_tb();

reg clk,rst; 
wire [2:0]count;

counter3bit dut(.clk(clk), .rst(rst), .count(count));

initial begin
    clk = 0;
    rst = 0;
    #20 rst = 1;
end
always #5 clk = ~clk;

initial #500 $finish; 

endmodule


//problem 4 testbench
module p4_tb();

reg clk;
wire clk_out;

clockDiv25MHz dut(.clk(clk), .clk_out(clk_out));

initial clk = 0;
always #5 clk = ~clk;

initial #200 $finish;   

endmodule
