module pc(
    input logic clk, rst_,
    input logic[31:0] next_pc,
    output logic[31:0] PC
);
timeunit 1ns;
timeprecision 100ps;

always_ff @(posedge clk or negedge rst_) begin
    if (!rst_)
        PC <= 32'h0;
    else PC <= next_pc; 
end


endmodule
