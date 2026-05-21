`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/13/2026 03:31:10 PM
// Design Name: 
// Module Name: receiver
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


module receiver #(parameter width =8)(clk,rst,uart_REC_dataH,rec_readyH,rec_dataH,rec_busy);
input clk,rst;
input uart_REC_dataH;
output rec_readyH,rec_busy;
output reg [width-1:0]rec_dataH;

localparam idle=2'd0,
           start=2'd1,
           store=2'd2,
           stop=2'd3;
      
reg [1:0]ns,cs;
reg [3:0]count;
reg [3:0]count_1;
wire count_en;
wire count_complete;           
wire data_fetch;
reg [width-1:0]temp;

always@(posedge clk or negedge rst)
begin
if(!rst) begin
cs<=idle;
rec_dataH<='b0;
end

else
cs<=ns;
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

          else begin 
              count<=count+1; 
              end            
             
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
else if(cs==store && count_complete)
 begin
          count_1<=count_1+1;      
end
else if(cs==idle) begin
    count_1<=4'd0;
    end
end

always@(*)
begin
 case(cs)  
idle:ns=(!uart_REC_dataH)?start:idle;
start:begin 
        if(data_fetch)
           ns=(!uart_REC_dataH)?start:idle;
        ns=(count_complete)?store:start;  
       end    
store:ns=(count_1==width-1 && count_complete)?stop:store;
stop:ns=(count_complete)?idle:stop; 
endcase
end
 
always@(posedge clk or negedge rst)
begin
if(!rst)
temp<=8'd0;
else if(cs==store && data_fetch)
    temp[count_1] <= uart_REC_dataH;
else if(cs==stop && data_fetch)
     rec_dataH <= temp;   
end  

assign count_en=(cs!=idle);
assign data_fetch=(count==4'd4);
assign count_complete=(count==4'd15);
assign rec_busy=(cs==idle)?1'b0:1'b1;
assign rec_readyH=(!rst)?1'b0:~rec_busy;
endmodule



