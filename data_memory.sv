`include "cpu_pkg.sv"
import cpu_pkg::*;

module data_memory(
    input logic clk,
    input logic [31:0] write_addr, write_data, // write_addr is the alu result for store
    input CTRL_SIGNALs_t ctrl_signals,
    
    output logic [31:0] read_data

);
timeunit 1ns;
timeprecision 100ps;

logic[31:0] MEMORY[255:0];

// synchronous write
always_ff@(posedge clk) begin
    if(ctrl_signals.memWrite)
        MEMORY[write_addr >> 2] <= write_data;
end
// asynchronous read
always_comb begin
    if(ctrl_signals.memRead)
        read_data = MEMORY[write_addr >> 2];
    else read_data = 32'h0;

end

endmodule
