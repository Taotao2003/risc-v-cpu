`include "cpu_pkg.sv"
import cpu_pkg::*;

module id_ex_reg(
    input logic clk, rst_,
    input logic[31:0] pc_plus4_in, rdata1_in, rdata2_in,
    input logic[4:0] rs1_in, rs2_in, rd_in,
    input logic[6:0] opcode_in,
    input logic[2:0] funct3_in,
    input logic[6:0] funct7_in,
    input logic[31:0] alu_imm32_in,
    input CTRL_SIGNALs_t ctrl_signals_in,
    input IMM32s_t imm32_in,
    
    output logic [31:0] pc_plus4, rdata1, rdata2,
    output logic [4:0] rs1, rs2, rd,
    output logic [6:0] opcode,
    output logic [2:0] funct3,
    output logic [6:0] funct7,
    output logic[31:0] alu_imm32,
    output CTRL_SIGNALs_t ctrl_signals,
    output IMM32s_t imm32
);
timeunit 1ns;
timeprecision 100ps;

always_ff @(posedge clk or negedge rst_) begin
    if (!rst_) begin
        pc_plus4 <= 32'd0;
        rdata1 <= 32'd0;
        rdata2 <= 32'd0;
        rs1 <= 5'd0;
        rs2 <= 5'd0;
        rd <= 5'd0;
        funct3 <= 3'd0;
        funct7 <= 7'd0;
        opcode <= 7'd0;
        alu_imm32 <= 32'd0;
        ctrl_signals  <= '{default:1'b0};
        imm32 <= '{default:32'b0};
    end else begin
        pc_plus4 <= pc_plus4_in;
        rdata1 <= rdata1_in;
        rdata2 <= rdata2_in;
        rs1 <= rs1_in;
        rs2 <= rs2_in;
        rd <= rd_in;
        funct3 <= funct3_in;
        funct7 <= funct7_in;
        opcode <= opcode_in;
        alu_imm32 <= alu_imm32_in;
        ctrl_signals  <= ctrl_signals_in;
        imm32 <= imm32_in;   
    end
end

endmodule
