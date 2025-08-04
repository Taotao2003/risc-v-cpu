module pc_update(
    input  logic [31:0] PC,
    input  logic [31:0] imm32_branch, 
    input  logic [31:0] imm32_jump,    
    input  logic branch, //branch taken
    input  logic jump,

    output logic [31:0] pc_plus4, // used for link
    output logic [31:0] next_pc 
);
timeunit 1ns;
timeprecision 100ps;

logic [31:0] branch_target;
logic [31:0] jump_target;

assign pc_plus4 = PC + 32'd4;
assign branch_target = pc_plus4 + (imm32_branch << 2);
assign jump_target = PC + imm32_jump;

always_comb begin
    if (jump) next_pc = imm32_jump;
    else if (branch) next_pc = branch_target;
    else next_pc = pc_plus4;
 
end

endmodule
