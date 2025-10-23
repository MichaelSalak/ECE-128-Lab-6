`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/15/2025 08:41:22 PM
// Design Name: 
// Module Name: SRLatchFF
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

//                                       Problem 1
//-------------------------------------------------------------------------------------------

//set reset latch: S=1 --> set value to 1, R=1 --> reset value to 0
module SRLatch(input S,R, output Q,Qn);

    assign Q = ~(R|Qn);
    assign Qn = ~(S|Q);
endmodule

//SR flip flop
module SRFF(input S, input R,clk, output reg Q, output Qn);

assign Qn = ~Q; //Qn can be computed combinationally

always @(posedge clk) begin
    case({S,R})
        2'b00: Q <= Q;   //hold value
        2'b01: Q <= 0;   //reset value
        2'b10: Q <= 1;   //set value
        2'b11: Q <= 1'bx;    //invalid
    endcase
end
endmodule

//                                       Problem 2
//-------------------------------------------------------------------------------------------

//synchronous DFF
module DFFsynch(input D,clk,rst, output reg Q);

always @(posedge clk) begin
    if(!rst)
        Q <= 0;
    else
        Q <= D;      
end
endmodule

//asynchronous DFF
module DFFasynch(input D,clk,rst, output reg Q);

always @(posedge clk or negedge rst) begin  //reset occurs independent of clock when rst=0
    if(!rst)
        Q <= 0;
    else
        Q <= D;      
end
endmodule

//                                       Problem 3
//-------------------------------------------------------------------------------------------

//counter
module counter3bit(input clk,rst, output [2:0]count);
    
    wire T0,T1,T2;
    assign T0 = 1'b1;       //always toggle T0
    assign T1 = count[0];   //toggle T1 when last bit is 1
    assign T2 = count[1] & count[0];    //toggle T2 when last two bits are 1
    
    //instantiate TFFs
    TFF tff0(.T(T0), .clk(clk), .rst(rst), .Q(count[0]));   
    TFF tff1(.T(T1), .clk(clk), .rst(rst), .Q(count[1]));   
    TFF tff2(.T(T2), .clk(clk), .rst(rst), .Q(count[2]));   
endmodule

//TFF
module TFF(input T,clk,rst, output reg Q);

always @(posedge clk) begin
    if(!rst)
        Q <= 0;
    else if(T)
        Q <= ~Q;
    else
        Q <= Q;
end
endmodule

//                                       Problem 4
//-------------------------------------------------------------------------------------------

//100MHz default clock --> 4x delay
module clockDiv25MHz(input clk, output reg clk_out);

initial clk_out = 0;
reg counter = 1'b0;

always @(posedge clk) begin
    counter <= counter + 1;
    if(counter == 1'b1) begin  //toggle every 2 clock cycles for 4 cycle period
        clk_out <= ~clk_out;   
        counter <= 0; 
    end
end
endmodule

//                                       Problem 5
//-------------------------------------------------------------------------------------------

//debouncer
module debouncer(input raw, input clk, output reg clean);

reg [2:0]counter = 0;
initial clean = 0;

always @(posedge clk) begin
    if(raw) begin
        if(counter != 3'b111)
            counter <= counter + 1; //debounce button press
    end else begin
        if(counter != 0) 
            counter <= counter - 1; //debounce button release
    end
    
    if(counter == 3'b111)
        clean <= 1;
    else if(counter == 3'b000)
        clean <= 0;
end
endmodule