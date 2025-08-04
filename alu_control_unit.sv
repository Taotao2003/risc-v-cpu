`include "cpu_pkg.sv"
import cpu_pkg::*;

module alu_control_unit(
    input logic[2:0] funct3,
    input logic[6:0] funct7,
    input logic[1:0] aluOp,
    output ALUOPs_t operation
);
timeunit 1ns;
timeprecision 100ps;

always_comb begin
unique case (aluOp)
    2'b00: operation = ALU_ADD; // load/store = ADD
    2'b01: operation = ALU_SUB; // branch = SUB
    2'b10: begin // R-type: decode funct7 & funct3
        unique case({funct7[5], funct3})
            4'b0_000: operation = ALU_ADD;
            4'b1_000: operation = ALU_SUB;
            4'b0_111: operation = ALU_AND;
            4'b0_110: operation = ALU_OR;
            4'b0_100: operation = ALU_XOR;
            4'b0_001: operation = ALU_SLL;
            4'b0_101: operation = ALU_SRL;
            4'b1_101: operation = ALU_SRA;
            4'b0_010: operation = ALU_SLT;
            4'b0_011: operation = ALU_SLTU;
            default:  operation = ALU_ADD;
        endcase
    end
    2'b11: begin // I-type immediates
        unique case (funct3)
            3'b000: operation = ALU_ADD; 
            3'b010: operation = ALU_SLT;
            3'b011: operation = ALU_SLTU;
            3'b100: operation = ALU_XOR;
            3'b110: operation = ALU_OR;
            3'b111: operation = ALU_AND;
            3'b001: operation = ALU_SLL;
            3'b101: begin
                if (funct7[5] == 1'b0) operation = ALU_SRL; 
                else operation = ALU_SRA; 
            end
            default: operation = ALU_ADD;
        endcase
    end
    default: operation = ALU_ADD;    
endcase

end
endmodule
