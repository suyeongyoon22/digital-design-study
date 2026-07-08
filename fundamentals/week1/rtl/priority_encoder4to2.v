`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/07/08 20:37:21
// Design Name: 
// Module Name: priority_encoder4to2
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


module priority_encoder4to2 (
    input  wire [3:0] in,
    output reg  [1:0] pos,
    output reg        valid
);

    always @(*) begin
        casez (in)
            4'b1???: begin pos = 2'b11; valid = 1'b1; end
            4'b01??: begin pos = 2'b10; valid = 1'b1; end
            4'b001?: begin pos = 2'b01; valid = 1'b1; end
            4'b0001: begin pos = 2'b00; valid = 1'b1; end
            default: begin pos = 2'b00; valid = 1'b0; end
        endcase
    end

endmodule
