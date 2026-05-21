`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/12/2026 02:47:00 PM
// Design Name: 
// Module Name: baud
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


module baud #(parameter CLK_FREQ = 50000000,parameter BAUD = 9600)(
    input sys_rst_l,
    input sys_clk,
    output reg baud_clk
);

    reg [31:0] count;

    localparam BAUD_FREQ = CLK_FREQ / (16 * BAUD);

    always @(posedge sys_clk or negedge sys_rst_l) begin

        if(!sys_rst_l) begin
            baud_clk <= 0;
            count <= 0;
        end

        else begin

            if(count == (BAUD_FREQ/2)-1) begin
                baud_clk <= ~baud_clk;
                count <= 0;
            end

            else begin
                count <= count + 1;
            end

        end

    end

endmodule

