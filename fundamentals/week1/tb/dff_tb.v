`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/07/10 15:57:58
// Design Name: 
// Module Name: dff_tb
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


`timescale 1ns / 1ps

module dff_tb;

    reg  clk;
    reg  rst;
    reg  d;
    wire q;

    // DUT(Device Under Test) 인스턴스화
    dff uut (
        .clk(clk),
        .rst(rst),
        .d(d),
        .q(q)
    );

    // 클럭 생성: 10ns 주기 (5ns High, 5ns Low)
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        // 초기화 및 리셋 테스트
        rst = 1; d = 0;
        #12;              // 클럭 한 사이클 이상 대기 (리셋 반영 확인)
        rst = 0;

        // D가 클럭과 상관없이 바뀌어도 Q는 posedge에서만 반응하는지 확인
        d = 0;
        #10;
        d = 1;
        #7;                // 클럭 에지 사이에서 바꿔봄 (비동기적으로)
        d = 0;
        #10;
        d = 1;
        #20;

        $finish;
    end

endmodule