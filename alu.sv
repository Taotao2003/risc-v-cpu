`include "cpu_pkg.sv"
import cpu_pkg::*;

module alu(
    input logic [31:0] in_a, in_b,
    input ALUOPs_t op,
    output logic [31:0] result,
    output logic zero
);
timeunit 1ns;
timeprecision 100ps;

always_comb begin
    unique case(op)
        ALU_ADD: result = in_a + in_b;
        ALU_SUB: result = in_a - in_b;
        ALU_AND: result = in_a & in_b;
        ALU_OR: result = in_a | in_b;
        ALU_XOR: result = in_a ^ in_b;
        ALU_SLL: result = in_a << in_b[4:0];
        ALU_SRL: result = in_a >> in_b[4:0];
        ALU_SRA: result = in_a >>> in_b[4:0];
        ALU_SLT: result = ($signed(in_a) < $signed(in_b)) ? 32'd1 : 32'd0;
        ALU_SLTU: result = (in_a < in_b) ? 32'd1 : 32'd0;
        default: result = 32'hx;   
    endcase
end

assign zero = (result == 32'b0);

endmodule
