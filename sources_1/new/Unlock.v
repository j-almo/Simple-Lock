`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/06/2025 01:17:48 PM
// Design Name: 
// Module Name: Unlock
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


module Unlock(
input c, rst, clk,
output reg l, b, 
output reg [2:0] attempts
    );
    
    
     reg [1:0] state;
     
     always @(posedge clk) 
     if (rst == 0) begin
     attempts <= 0;
     end
    
    parameter s0 = 2'd0,
              s1 = 2'd1,
              s2 = 2'd2;
             
              
  always @(posedge clk) 
    if (rst == 0) begin
        state = s0;
        l <= 0;
        b <= 0;
        attempts <= attempts;
    end
     else begin
        case(state) s0: begin
        l <= 0;
        b <= 0;
        if (c == 1) state = s1;
        else state = s2;
      end
   s1: begin 
        l <= 1;
        b <= 0;
        #200
        attempts <= 0;
        state = s0;
      end
   s2: begin
        l <= 0;
        b <= 1;
        attempts <= attempts + 1;
      
        #200
        state = s0;
      end   
      endcase
      if (attempts >= 4) begin
      attempts <= 0;
      end
      end
     
    
    
endmodule
