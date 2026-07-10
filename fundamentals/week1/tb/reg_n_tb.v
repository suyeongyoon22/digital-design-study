`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/07/10 16:10:10
// Design Name: 
// Module Name: reg_n_tb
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




module reg_n_tb;

    parameter WIDTH = 8;

    reg                  clk;
    reg                  rst;
    reg  [WIDTH-1:0]     d;
    wire [WIDTH-1:0]     q;

    // DUT 인스턴스화 — #(.WIDTH(8))로 파라미터 값을 명시
    reg_n #(
        .WIDTH(WIDTH)
    ) uut (
        .clk(clk),
        .rst(rst),
        .d(d),
        .q(q)
    );

    // 클럭 생성: 10ns 주기
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        // 1) 리셋 테스트: q가 확실히 0으로 초기화되는지 확인
        rst = 1;
        d   = 8'hFF;      // 리셋 중엔 d가 뭐든 상관없어야 함
        #12;
        rst = 0;

        // 2) 클럭 에지에서 d 값이 정상적으로 저장되는지 확인
        d = 8'hAA;        // 8'b1010_1010
        #10;

        d = 8'h55;        // 8'b0101_0101
        #10;

        d = 8'hF0;
        #7;               // 클럭 에지와 어긋난 타이밍에 바꿔봄 (비동기적으로)
        d = 8'h0F;
        #10;

        // 3) 동작 중간에 다시 리셋 걸어보기
        rst = 1;
        #10;
        rst = 0;

        d = 8'hC3;
        #20;

        $finish;
    end

endmodule
