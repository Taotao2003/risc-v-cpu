module instru_memory(
    input logic clk, rst_,
    input logic[31:0] addr,
    output logic [31:0] instr
);
timeunit 1ns;
timeprecision 100ps;

logic [31:0] MEMORY [255:0]; // 256 of 32 bit wide memory cells

always_ff @(posedge clk or negedge rst_) begin
    if(!rst_)
        instr <= 32'h0;
    else instr <= MEMORY[addr >> 2]; 
    // MEMORY[addr] does not work as it reads by stride of 4s like mem[0], mem[4], mem[8]
end

endmodule
