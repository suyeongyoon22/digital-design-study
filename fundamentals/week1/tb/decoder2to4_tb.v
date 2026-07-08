`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/07/08 20:34:30
// Design Name: 
// Module Name: decoder2to4_tb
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

module decoder2to4_tb;

    reg  [1:0] sel;
    reg        en;
    wire [3:0] y;

    decoder2to4 uut (
        .sel(sel),
        .en(en),
        .y(y)
    );

    initial begin
        en = 1;

        sel = 2'b00; #10;
        if (y !== 4'b0001) $display("FAIL: sel=00, y=%b", y);
        else $display("PASS: sel=00");

        sel = 2'b01; #10;
        if (y !== 4'b0010) $display("FAIL: sel=01, y=%b", y);
        else $display("PASS: sel=01");

        sel = 2'b10; #10;
        if (y !== 4'b0100) $display("FAIL: sel=10, y=%b", y);
        else $display("PASS: sel=10");

        sel = 2'b11; #10;
        if (y !== 4'b1000) $display("FAIL: sel=11, y=%b", y);
        else $display("PASS: sel=11");

        en = 0; sel = 2'b00; #10;
        if (y !== 4'b0000) $display("FAIL: en=0, y=%b", y);
        else $display("PASS: en=0 disables output");

        $finish;
    end

endmodule
