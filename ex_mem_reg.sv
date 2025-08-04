`include "cpu_pkg.sv"
import cpu_pkg::*;


module ex_mem_reg(
    input logic clk, rst_,
    input logic [31:0] pc_plus4_in, result_in, write_data_in,
    input logic [4:0] rd_in,
    input logic zero_in,
    input CTRL_SIGNALs_t ctrl_signals_in,
    input IMM32s_t imm32_in,
    
    output logic [31:0] pc_plus4, result, write_data,
    output logic [4:0] rd,
    output logic zero,
    output CTRL_SIGNALs_t ctrl_signals,
    output IMM32s_t imm32
);
timeunit 1ns;
timeprecision 100ps;

always_ff @(posedge clk or negedge rst_) begin
    if (!rst_) begin
        pc_plus4 <= 32'd0;
        result <= 32'd0;
        write_data <= 32'd0;
        rd <= 5'd0;
        zero <= 1'd0;
        ctrl_signals  <= '{default:1'b0};
        imm32 <= '{default:32'b0};
    end else begin
        pc_plus4 <= pc_plus4_in;
        result <= result_in;
        write_data <= write_data_in;
        rd <= rd_in;
        zero <= zero_in;
        ctrl_signals <= ctrl_signals_in;
        imm32 <= imm32_in;
    end
end

endmodule
