module alu (
    input [7:0] a,
    input [7:0] b,
    input [2:0] opc,
    output reg [7:0] res
);

always @(*) begin
    case (opc)
        3'b000: res = a + b;
        3'b001: res = a - b;
        3'b010: res = a & b;
        3'b011: res = ~a;
        default: res = 8'b00000000;
    endcase
end

endmodule