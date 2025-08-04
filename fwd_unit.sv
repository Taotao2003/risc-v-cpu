module fwd_unit(
    input [4:0] rs1_ID_EX, rs2_ID_EX,           
    input [4:0] rd_EX_MEM, rd_MEM_WB,    
    input regWrite_EX_MEM, regWrite_MEM_WB,
    
    output logic[1:0] forward_a, forward_b
);
timeunit 1ns;
timeprecision 100ps;

always_comb begin
    forward_a = 2'b00;
    forward_b = 2'b00;
    
    // operand A
    if (rd_EX_MEM != '0 && regWrite_EX_MEM == 1'b1 && rd_EX_MEM == rs1_ID_EX) 
        forward_a = 2'b10;
    else if (rd_MEM_WB != '0 && regWrite_MEM_WB == 1'b1 && rd_MEM_WB == rs1_ID_EX) 
        forward_a = 2'b01;
    
    // operand B
    if (rd_EX_MEM != '0 && regWrite_EX_MEM == 1'b1 && rd_EX_MEM == rs2_ID_EX) 
        forward_b = 2'b10;
    
    else if (rd_MEM_WB != '0 && regWrite_MEM_WB == 1'b1 && rd_MEM_WB == rs2_ID_EX) 
        forward_b = 2'b01;

end


endmodule
