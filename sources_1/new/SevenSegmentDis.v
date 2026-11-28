`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/06/2025 01:24:36 PM
// Design Name: 
// Module Name: SevenSegmentDis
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


module SevenSegmentDis(
input [3:0] n, 
input clk,
input rst,
output reg [3:0] d
    );
    
            reg [3:0] state;
    
    parameter s0 = 4'd0,
              s1 = 4'd1,
              s2 = 4'd2,
              s3 = 4'd3,
              s4 = 4'd4,
              s5 = 4'd5,
              s6 = 4'd6,
              s7 = 4'd7,    
              s8 = 4'd8,
              s9 = 4'd9;
              
              initial begin
    d = 0;
    end
              
   always @(posedge clk) 
    if (rst == 0) begin
        state = s0;
        d <= 4'd0;
    end
     else begin
        case(state) s0: begin
        d <= 4'd0;
        if (n == 4'd1) state = s1;
        else if (n == 4'd2) state = s2;
        else if (n == 4'd3) state = s3;
        else if (n == 4'd4) state = s4;
        else if (n == 4'd5) state = s5;
        else if (n == 4'd6) state = s6;
        else if (n == 4'd7) state = s7;
        else if (n == 4'd8) state = s8;
        else if (n == 4'd9) state = s9;
        else if (rst == 1) state = s0;
        else state = s0;
      end
   s1: begin 
        d <= 4'd1;
        if (n == 4'd0) state = s0;
        else if (n == 4'd2) state = s2;
        else if (n == 4'd3) state = s3;
        else if (n == 4'd4) state = s4;
        else if (n == 4'd5) state = s5;
        else if (n == 4'd6) state = s6;
        else if (n == 4'd7) state = s7;
        else if (n == 4'd8) state = s8;
        else if (n == 4'd9) state = s9;
        else if (rst == 1) state = s0;
        else state = s1;
      end
   s2: begin
                d <= 4'd2;
        if (n == 4'd0) state = s0;
        else if (n == 4'd1) state = s1;
        else if (n == 4'd3) state = s3;
        else if (n == 4'd4) state = s4;
        else if (n == 4'd5) state = s5;
        else if (n == 4'd6) state = s6;
        else if (n == 4'd7) state = s7;
        else if (n == 4'd8) state = s8;
        else if (n == 4'd9) state = s9;
        else if (rst == 1) state = s0;
        else state = s2;
      end
   s3: begin
              d <= 4'd3;
        if (n == 4'd0) state = s0;
        else if (n == 4'd2) state = s2;
        else if (n == 4'd1) state = s1;
        else if (n == 4'd4) state = s4;
        else if (n == 4'd5) state = s5;
        else if (n == 4'd6) state = s6;
        else if (n == 4'd7) state = s7;
        else if (n == 4'd8) state = s8;
        else if (n == 4'd9) state = s9;
        else if (rst == 1) state = s0;
        else state = s3;
      end
   s4: begin
        d <= 4'd4;
        if (n == 4'd0) state = s0;
        else if (n == 4'd2) state = s2;
        else if (n == 4'd3) state = s3;
        else if (n == 4'd1) state = s1;
        else if (n == 4'd5) state = s5;
        else if (n == 4'd6) state = s6;
        else if (n == 4'd7) state = s7;
        else if (n == 4'd8) state = s8;
        else if (n == 4'd9) state = s9;
        else if (rst == 1) state = s0;
        else state = s4;
      end
  s5 : begin
          d <= 4'd5;
        if (n == 4'd0) state = s0;
        else if (n == 4'd2) state = s2;
        else if (n == 4'd3) state = s3;
        else if (n == 4'd4) state = s4;
        else if (n == 4'd1) state = s1;
        else if (n == 4'd6) state = s6;
        else if (n == 4'd7) state = s7;
        else if (n == 4'd8) state = s8;
        else if (n == 4'd9) state = s9;
        else if (rst == 1) state = s0;
        else state = s5;
        end
 s6 : begin
         d <= 4'd6;
        if (n == 4'd0) state = s0;
        else if (n == 4'd2) state = s2;
        else if (n == 4'd3) state = s3;
        else if (n == 4'd4) state = s4;
        else if (n == 4'd5) state = s5;
        else if (n == 4'd1) state = s1;
        else if (n == 4'd7) state = s7;
        else if (n == 4'd8) state = s8;
        else if (n == 4'd9) state = s9;
        else if (rst == 1) state = s0;
        else state = s6;
        end
 s7 : begin
         d <= 4'd7;
        if (n == 4'd0) state = s0;
        else if (n == 4'd2) state = s2;
        else if (n == 4'd3) state = s3;
        else if (n == 4'd4) state = s4;
        else if (n == 4'd5) state = s5;
        else if (n == 4'd6) state = s6;
        else if (n == 4'd1) state = s1;
        else if (n == 4'd8) state = s8;
        else if (n == 4'd9) state = s9;
        else if (rst == 1) state = s0;
        else state = s7;
        end    
 s8 : begin
         d <= 4'd8;
        if (n == 4'd0) state = s0;
        else if (n == 4'd2) state = s2;
        else if (n == 4'd3) state = s3;
        else if (n == 4'd4) state = s4;
        else if (n == 4'd5) state = s5;
        else if (n == 4'd6) state = s6;
        else if (n == 4'd7) state = s7;
        else if (n == 4'd1) state = s1;
        else if (n == 4'd9) state = s9;
        else if (rst == 1) state = s0;
        else state = s8;
        end    
  s9 : begin
         d <= 4'd9;
        if (n == 4'd0) state = s0;
        else if (n == 4'd2) state = s2;
        else if (n == 4'd3) state = s3;
        else if (n == 4'd4) state = s4;
        else if (n == 4'd5) state = s5;
        else if (n == 4'd6) state = s6;
        else if (n == 4'd7) state = s7;
        else if (n == 4'd8) state = s8;
        else if (n == 4'd1) state = s1;
        else if (rst == 1) state = s0;
        else state = s9;
        end 
    endcase
  end          
endmodule
