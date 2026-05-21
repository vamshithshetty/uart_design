`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/18/2026 08:20:08 PM
// Design Name: 
// Module Name: top_module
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


module top_module #(parameter CLK_FREQ = 50000000,parameter BAUD = 9600,parameter width =8)(sys_clk,sys_rst_l,xmitH,xmit_dataH,uart_REC_dataH,uart_XMIT_dataH,xmit_doneH,rec_readyH,rec_dataH,rec_busy,xmit_active);
input sys_clk,sys_rst_l,xmitH,uart_REC_dataH;
input [7:0]xmit_dataH;
output uart_XMIT_dataH,xmit_doneH,rec_readyH,rec_busy,xmit_active;
output [7:0]rec_dataH;

wire baud_clk,sync_uart_REC_data_H;

baud #(.CLK_FREQ(CLK_FREQ),.BAUD(BAUD)) a1(.sys_rst_l (sys_rst_l), .sys_clk(sys_clk), .baud_clk(baud_clk));

transmit #(.width(width)) a2(.clk(baud_clk),.rst(sys_rst_l),.xmitH(xmitH),.xmit_dataH(xmit_dataH),.uart_XMIT_dataH(uart_XMIT_dataH),.xmit_doneH(xmit_doneH),.xmit_active(xmit_active));

synchronizer a3(.baud_clk(baud_clk),.sys_rst_l(sys_rst_l), .uart_REC_dataH(uart_REC_dataH),.sync_uart_REC_data_H(sync_uart_REC_data_H));

receiver #(.width(width)) a4(.clk(baud_clk),.rst(sys_rst_l),.uart_REC_dataH(sync_uart_REC_data_H),.rec_readyH(rec_readyH),.rec_dataH(rec_dataH),.rec_busy(rec_busy));
endmodule







