`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/07/10 15:54:07
// Design Name: 
// Module Name: dff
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

module dff (
    input  wire clk,      // 클럭 입력
    input  wire rst,      // 리셋 입력 (동기식, active-high)
    input  wire d,         // 데이터 입력
    output reg  q          // 저장된 출력 (reg 타입 주의!)
);

    always @(posedge clk) begin
        if (rst)
            q <= 1'b0;      // 리셋이면 0으로 초기화
        else
            q <= d;         // 아니면 클럭 에지에서 d 값을 저장
    end

endmodule
