module register_bank(
    read_data1, read_data2,
    write_data,
    write_reg,
    read_reg1, read_reg2,
    clk, we
);


input [7:0] write_data;
input [1:0] read_reg1, read_reg2, write_reg;
input clk, we;

output [7:0] read_data1;
output [7:0] read_data2;

reg [7:0] registers [3:0];

initial begin
    registers[0] = 8'd5;   // R0 = 5
    registers[1] = 8'd3;   // R1 = 3
    registers[2] = 8'd10;  // R2 = 10
    registers[3] = 8'd2;   // R3 = 2
end

// Read
assign read_data1 = registers[read_reg1];
assign read_data2 = registers[read_reg2];

// Write
always @(posedge clk) begin 
    if (we)
        registers[write_reg] <= write_data;
end

endmodule