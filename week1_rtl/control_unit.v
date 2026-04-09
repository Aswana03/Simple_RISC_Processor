`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.04.2026 15:03:57
// Design Name: 
// Module Name: control_unit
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


module control_unit (opc, reg1, reg2, we, instruction);

input [7:0] instruction;

output [2:0] opc;
output [1:0] reg1, reg2;
output reg we;

// Extract fields
assign opc  = instruction[7:5];
assign reg1 = instruction[4:3];
assign reg2 = instruction[2:1];

// Write enable logic
always @(*) begin 
    case(opc)
        3'b000: we = 1; // ADD
        3'b001: we = 1; // SUB
        3'b010: we = 1; // AND
        3'b011: we = 1; // NOT
        3'b100: we = 1; // LOAD
        3'b101: we = 0; // STORE
        default: we = 0;
    endcase
end

endmodule
