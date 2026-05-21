`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/18/2026 08:15:08 PM
// Design Name: 
// Module Name: synchronizer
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


module synchronizer(
input baud_clk, sys_rst_l, uart_REC_dataH,
output reg sync_uart_REC_data_H);
reg temp1;
always @(posedge baud_clk or negedge sys_rst_l) begin
        if(!sys_rst_l) begin
            sync_uart_REC_data_H <= 1;
            temp1 <= 1;
        end
        else begin
          
            temp1 <= uart_REC_dataH;           
            sync_uart_REC_data_H <= temp1;
        end
        
end
endmodule
