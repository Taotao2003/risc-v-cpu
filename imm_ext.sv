`include "cpu_pkg.sv"
import cpu_pkg::*;

module imm_ext (
    input  logic [31:0] instr,
    output IMM32s_t imm32s,
    output logic [31:0] alu_imm32
);

logic [11:0] I_lo, S_lo, B_lo;
logic [19:0] J_lo;

always_comb begin
    I_lo = instr[31:20];
    S_lo = {instr[31:25], instr[11:7]};
    B_lo = {instr[31], instr[7], instr[30:25], instr[11:8]};
    J_lo = {instr[31], instr[19:12], instr[20], instr[30:21]};
    
    imm32s.I = 32'd0;
    imm32s.S = 32'd0;
    imm32s.B = 32'd0;
    imm32s.J = 32'd0;
    alu_imm32 = 32'd0;

    unique case (instr[6:0])
        // I type 
        7'b0010011,
        7'b0000011, 
        7'b1100111: begin 
            imm32s.I = {{20{I_lo[11]}}, I_lo};
            alu_imm32 = imm32s.I;   
        end
        // Store
        7'b0100011: begin
            imm32s.S = {{20{S_lo[11]}}, S_lo};
            alu_imm32 = imm32s.S;
        end
       // Branch
        7'b1100011:
            imm32s.B = {{19{B_lo[11]}}, B_lo, 1'b0};
        // Jump
        7'b1101111:
            imm32s.J = {{11{J_lo[19]}}, J_lo, 1'b0};
        
        default: begin
            imm32s.I = 32'd0;
            imm32s.S = 32'd0;
            imm32s.B = 32'd0;
            imm32s.J = 32'd0;
            alu_imm32 = 32'd0;
        end

    endcase
end

endmodule

