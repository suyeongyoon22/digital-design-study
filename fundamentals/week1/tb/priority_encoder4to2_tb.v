`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/07/08 20:58:07
// Design Name: 
// Module Name: priority_encoder4to2_tb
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


`timescale 1ns/1ps

module priority_encoder4to2_tb;

    reg  [3:0] in;
    wire [1:0] pos;
    wire       valid;

    priority_encoder4to2 uut (
        .in(in),
        .pos(pos),
        .valid(valid)
    );

    initial begin
        in = 4'b0000; #10;
        if (valid !== 1'b0) $display("FAIL: no input case");
        else $display("PASS: no input -> valid=0");

        in = 4'b0001; #10;
        if (pos !== 2'b00) $display("FAIL: in=0001, pos=%b", pos);
        else $display("PASS: in=0001 -> pos=0");

        in = 4'b0110; #10; // 최상위 비트(bit2)가 우선
        if (pos !== 2'b10) $display("FAIL: in=0110, pos=%b", pos);
        else $display("PASS: in=0110 -> pos=2 (priority works)");

        in = 4'b1111; #10; // 전부 1이어도 최상위(bit3)만
        if (pos !== 2'b11) $display("FAIL: in=1111, pos=%b", pos);
        else $display("PASS: in=1111 -> pos=3 (highest priority)");

        $finish;
    end

endmodule
