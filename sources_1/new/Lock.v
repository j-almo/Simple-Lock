`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/06/2025 01:43:48 PM
// Design Name: 
// Module Name: Lock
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


module Lock(
input [3:0] n1, [3:0] n2,[3:0] n3, [3:0] n4, [3:0] n5, [3:0] n6, 
input  [3:0] change1, [3:0] change2, [3:0] change3, [3:0] change4, [3:0] change5, [3:0] change6,
input set,
input rst,
input clk,
output  [3:0] displayOut1, [3:0] displayOut2, [3:0] displayOut3, [3:0] displayOut4, [3:0] displayOut5, [3:0] displayOut6,
output reg lockTimeOut, lockState, 
output wire beep,
output reg [3:0] correct1, correct2, correct3, correct4, correct5, correct6,
output [2:0] attemptsOutput
//output cOutput
    );
    
    always @(posedge clk) begin
        if (rst == 0) begin
            correct1 <= 0;
            correct2 <= 0;
            correct3 <= 0;
            correct4 <= 0;
            correct5 <= 0;
            correct6 <= 0;
            lockState <= 0;
            lockTimeOut <= 0;
        end
    end
    
    wire c;
    wire [2:0] attempts;
    wire unlockSignal;

CodeChecker checkFirstDigit(.digitOne(n1),.digitTwo(n2), .digitThree(n3), 
                            .digitFour(n4), .digitFive(n5), .digitSix(n6), 
                            .clk(clk), .rst(rst), .c(c), .correct1(correct1),
                            .correct2(correct2), .correct3(correct3),
                            .correct4(correct4), .correct5(correct5), 
                            .correct6(correct6));//, .attempts(attempts));
                            
Unlock unlock(.c(c), .clk(clk), .rst(rst), .l(unlockSignal), .b(beep), 
              .attempts(attempts));
              
              assign attemptsOutput = attempts;
              
             
    
    
    
    //displays six numbers and then checks code
    SevenSegmentDis display1(.n(n1), .clk(clk), .rst(rst), .d(displayOut1));
    SevenSegmentDis display2(.n(n2), .clk(clk), .rst(rst), .d(displayOut2));
    SevenSegmentDis display3(.n(n3), .clk(clk), .rst(rst), .d(displayOut3));
    SevenSegmentDis display4(.n(n4), .clk(clk), .rst(rst), .d(displayOut4));
    SevenSegmentDis display5(.n(n5), .clk(clk), .rst(rst), .d(displayOut5));
    SevenSegmentDis display6(.n(n6), .clk(clk), .rst(rst), .d(displayOut6));   
   
   
   localparam one_second = 5;
   reg [31 : 0] cycle_counter;
   
    always @(posedge clk) begin
        if (rst == 0) begin
            lockState <= 0;
            lockTimeOut <= 0;
            cycle_counter <= 0;
        end else begin
            lockState <= unlockSignal;
            
            if (unlockSignal == 1) begin
                if (cycle_counter >= one_second - 1) begin
                    cycle_counter <= 0;
                    lockTimeOut <= lockTimeOut + 1;
                end else begin
                    cycle_counter <= cycle_counter + 1;
                end
            end else begin
                cycle_counter <= 0;
                lockTimeOut <= 0;
            end
            
            if (lockTimeOut >=15) lockState <=0;
            
            if (set && unlockSignal) begin
                correct1 <= change1;
                correct2 <= change2;
                correct3 <= change3;
                correct4 <= change4;
                correct5 <= change5;
                correct6 <= change6;
                lockState <= 1;
            end
            if (attemptsOutput >= 3) begin
            lockState <=0;
            lockTimeOut <= 1;
            end
        end
    end
                

    
    
    

   
    
                 
    
    
    
endmodule
