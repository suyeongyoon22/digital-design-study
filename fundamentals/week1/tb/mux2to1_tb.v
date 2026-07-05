`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/07/05 20:42:05
// Design Name: 
// Module Name: mux2to1_tb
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

module mux2to1_tb;

    reg sel, a, b;
    wire y;

    mux2to1 uut (
        .sel(sel),
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin
        a = 1; b = 0; sel = 0;
        #10;
        if (y !== a) $display("FAIL: sel=0 case, y=%b expected=%b", y, a);
        else $display("PASS: sel=0 case");

        a = 1; b = 0; sel = 1;
        #10;
        if (y !== b) $display("FAIL: sel=1 case, y=%b expected=%b", y, b);
        else $display("PASS: sel=1 case");

        $finish;
    end

endmodule
