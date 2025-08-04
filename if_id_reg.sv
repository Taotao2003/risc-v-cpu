module if_id_reg(
    input logic clk, rst_,
    input logic stall, flush,
    input logic [31:0] instr_in, pc_plus4_in,
    output logic [31:0] instr, pc_plus4  
);

timeunit 1ns;
timeprecision 100ps;

always_ff @(posedge clk or negedge rst_) begin

    if(!rst_) begin
        instr <= 32'h0;
        pc_plus4 <= 32'h0;
    end
    else if (!stall) begin
        if (flush) {instr, pc_plus4} <= {64'h0};
        else {instr, pc_plus4} <= {instr_in, pc_plus4_in};
    end
    

end


endmodule
