module hzd_det_unit( 
    input logic[4:0] rs1_ID, rs2_ID, rd_EX,
    input logic memRead_EX,

    output logic flush, stall
);
timeunit 1ns;
timeprecision 100ps;

always_comb begin
    stall = 0;
    flush = 0;
    // checks if the current ex stage is a load instruction or not,
    // if it is, check the next instruction uses the load register, if so, stall
    if (memRead_EX && rd_EX != '0 && (rd_EX == rs1_ID || rd_EX == rs2_ID)) begin
        stall = 1;
        flush = 1;
    end
end




endmodule
