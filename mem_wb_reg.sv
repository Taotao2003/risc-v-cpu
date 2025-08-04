`include "cpu_pkg.sv"
import cpu_pkg::*;

module mem_wb_reg(
    input logic clk, rst_,
    input logic[31:0] read_data_in, // data read from memory for load instru
    input logic[31:0] alu_result_in,
    input logic[4:0] rd_in, // which dest reg to write into
    input CTRL_SIGNALs_t ctrl_signals_in,  
    
    output logic[31:0] read_data, alu_result,
    output logic[4:0] rd,
    output CTRL_SIGNALs_t ctrl_signals
);
timeunit 1ns;
timeprecision 100ps;

always_ff@(posedge clk, negedge rst_) begin
    if (!rst_) begin
        read_data <= 32'd0;
        alu_result <= 32'd0;
        rd <= 32'd0;
        ctrl_signals <= '{default:1'b0};
    end else begin
        read_data <= read_data_in;
        alu_result <= alu_result_in;
        rd <= rd_in;
        ctrl_signals <= ctrl_signals_in;
    end
    


end

endmodule
