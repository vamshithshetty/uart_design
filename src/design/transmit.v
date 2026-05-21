`timescale 1ns/1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/12/2026 03:12:53 PM
// Design Name: 
// Module Name: transmit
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


 module transmit #(parameter width =8)(clk,rst,xmitH,xmit_dataH,uart_XMIT_dataH,xmit_doneH,xmit_active);
input xmitH;
input clk,rst;
input [width-1:0]xmit_dataH;
output reg uart_XMIT_dataH;
output reg xmit_doneH,xmit_active;

localparam idle=2'd0,
           start=2'd1,
           data_trans=2'd2,
           stop=2'd3;
 reg [1:0]cs,ns;          
 reg [3:0]count;
 reg [3:0]count_1;
 wire count_en;
 wire count_complete;
 reg [width-1:0]temp;
always@(posedge clk or negedge rst)
begin
if(!rst) begin
cs<=idle;
end
else begin
cs<=ns;
end
end 

always@(posedge clk or negedge rst)
begin
if(!rst)
begin
count<=4'd0;
end
else if(count_en)
 begin
          if(count==4'd15)
          begin
              count<=4'd0;
          end
          else
              count<=count+1;      
end
else begin
    count<=4'd0;
    end
end

always@(posedge clk or negedge rst)
begin
if(!rst)
begin
count_1<=4'd0;
end
else if(cs==data_trans && count_complete)
 begin
          count_1<=count_1+1;      
end
else if(cs==idle) begin
    count_1<=4'd0;
    end
end

always@(*) begin 
ns=cs;
case(cs)
idle:ns=(xmitH)?start:idle;
start:ns=(count_complete)?data_trans:start;
data_trans:ns=(count_1==width-1 && count_complete)?stop:data_trans;
stop:ns=(count_complete)?idle:stop;
endcase
end

always@(posedge clk or negedge rst) begin
if(!rst) begin 
 uart_XMIT_dataH<=1'b1;
 temp<='b0;
 xmit_active<=1'b0;
 xmit_doneH<=1'b0;
 end
 else 
case(cs)
idle: begin uart_XMIT_dataH<=1'b1; temp<=(cs==idle && xmitH)?xmit_dataH:'b0; xmit_active<=1'b0;xmit_doneH<=1'b1; end
start: begin uart_XMIT_dataH<=1'b0; xmit_active<=1'b1;xmit_doneH<=1'b0; end
data_trans:begin uart_XMIT_dataH<=temp[count_1]; xmit_active<=1'b1;xmit_doneH<=1'b0; end
stop:begin uart_XMIT_dataH<=1'b1;xmit_active<=1'b1;xmit_doneH<=1'b0; end
endcase
end



assign count_en=(cs==idle)?1'b0:1'b1;
assign count_complete=(count==4'd15);
endmodule

