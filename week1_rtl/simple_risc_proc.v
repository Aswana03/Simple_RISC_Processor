module simple_risc_proc (result, instruction, clk);

input [7:0] instruction;
input clk;
output [7:0] result;

// Internal wires
wire [2:0] opcode;
wire [1:0] reg1, reg2;
wire we;

wire [7:0] data_1, data_2;

// Control Unit
control_unit CU (
    opcode,
    reg1,
    reg2,
    we,
    instruction
);

// Register Bank
register_bank RB (
    data_1,
    data_2,
    result,
    reg1,
    reg2,
    reg1,
    clk,
    we
);

// ALU
alu ALU1 (
    result,
    data_1,
    data_2,
    opcode
);

endmodule