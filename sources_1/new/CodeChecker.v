`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/06/2025 01:05:21 PM
// Design Name: 
// Module Name: CodeChecker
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


module CodeChecker(
input [3:0] digitOne, 
input [3:0] digitTwo, [3:0] digitThree, [3:0] digitFour, [3:0] digitFive, [3:0] digitSix,
input [3:0] correct1, [3:0] correct2, [3:0] correct3, [3:0] correct4, [3:0] correct5, [3:0]correct6,
input clk,
input rst,
output reg c//, attempts
    );
    
        reg [2:0] state;
     always @(posedge clk) begin
     if (rst == 0) begin
            c <= 0;
        end
        end

    parameter s0 = 3'd0,
              s1 = 3'd1,
              s2 = 3'd2,
              s3 = 3'd3,
              s4 = 3'd4,
              s5 = 3'd5,
              s6 = 3'd6;  
              
                
             
              
   always @(posedge clk) 
    if (rst == 0) begin
        state = s0;
        //attempts <= 0;
    end
     else
      begin
        case(state) s0: begin
        c <= 0;
        if (digitOne == correct1) state = s1;
        else state = s0;
      end
   s1: begin 
        c <= 0;
        if (digitTwo == correct2) state = s2;
        else state = s0;
      end
   s2: begin
        c <= 0;
        if (digitThree == correct3) state = s3;
        else state = s0;
      end
   s3: begin
        c <= 0;
        if (digitFour == correct4) state = s4;
        else state = s0;
      end
   s4: begin
        c <= 0;
        if (digitFive == correct5) state = s5;
        else state = s0;
      end
  s5 : begin
  c <= 0;
        if (digitSix == correct6) state = s6;
        else state = s0;
        end
 s6 : begin
 c <= 1;
 state = s0;
     end
    endcase
  end          
              
endmodule
