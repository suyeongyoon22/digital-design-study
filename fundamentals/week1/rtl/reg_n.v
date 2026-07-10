`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/07/10 16:06:40
// Design Name: 
// Module Name: reg_n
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


module reg_n #(
    parameter WIDTH = 8          // 기본값 8비트, 인스턴스화할 때 바꿀 수 있음
)(
    input  wire                  clk,
    input  wire                  rst,
    input  wire [WIDTH-1:0]      d,
    output reg  [WIDTH-1:0]      q
);

    always @(posedge clk) begin
        if (rst)
            q <= {WIDTH{1'b0}};   // WIDTH개의 0으로 채움
        else
            q <= d;
    end

endmodule
