`include "cpu_pkg.sv"
import cpu_pkg::*;

module cpu(
    input clk, rst_
);
timeunit 1ns;
timeprecision 100ps;

// IF
logic [31:0] PC, next_pc_IF, pc_plus4_IF, instr_IF;
logic [31:0] real_next_pc;
// ID
logic stall, flush;
logic [31:0] instr_ID, pc_plus4_ID;
logic [6:0] opcode_ID, funct7_ID;
logic [2:0] funct3_ID;
logic [4:0] rs1_ID, rs2_ID, rd_ID;
logic [31:0] rdata1_ID, rdata2_ID, alu_imm32_ID, wbdata;
IMM32s_t imm32_ID;
CTRL_SIGNALs_t ctrl_ID;

// EX
logic [31:0] PC_plus4_EX, rdata1_EX, rdata2_EX, alu_imm32_EX;
logic [4:0] rs1_EX, rs2_EX, rd_EX;
logic [6:0] opcode_EX, funct7_EX;
logic [2:0] funct3_EX;
CTRL_SIGNALs_t ctrl_EX;
IMM32s_t imm32_EX;

logic [31:0] alu_in_a, alu_in_b, result_EX;
logic zero;
ALUOPs_t operation;

// M
logic [31:0] pc_plus4_MEM, result_MEM, rdata2_MEM, read_data_MEM;
logic [4:0] rd_MEM;
logic zero_MEM;
CTRL_SIGNALs_t ctrl_MEM;
IMM32s_t imm32_MEM;

// WB
logic[31:0] read_data_WB, result_WB;
logic[4:0] rd_WB;
CTRL_SIGNALs_t ctrl_WB;

// FWD UNIT
logic [1:0] forward_a, forward_b;
logic [31:0] forward_b_mux_out;





hzd_det_unit hzd_det_unit(.rs1_ID(rs1_ID), .rs2_ID(rs2_ID), .rd_EX(rd_EX),
                          .flush(flush), .stall(stall));
                          
    
assign real_next_pc = stall ? PC : next_pc_IF;


// Instruction Fetch Stage 
pc_update pc_update(.PC(PC), .imm32_branch(imm32_EX.B), .imm32_jump(imm32_EX.J), .branch(ctrl_EX.branch), .jump(ctrl_EX.jump), 
                    .pc_plus4(pc_plus4_IF), .next_pc(next_pc_IF));
                    
pc pc(.clk(clk), .rst_(rst_), .next_pc(next_pc_IF),
      .PC(PC));
      
instru_memory instru_memory(.clk(clk), .rst_(rst_), .addr(PC), 
                            .instr(instr_IF));

// IF-ID Pipeline
// temporary assignment for stall and flush, change it after adding hazard detection
//assign stall = 0;
//assign flush = 0;

if_id_reg if_id_reg(.clk(clk), .rst_(rst_), .stall(stall), .flush(flush), .instr_in(instr_IF), .pc_plus4_in(pc_plus4_IF), 
                    .instr(instr_ID), .pc_plus4(pc_plus4_ID));


// Instruction Decode Stage 
instru_decoder instru_decoder(.instr(instr_ID), 
                              .opcode(opcode_ID), .rd(rd_ID), .funct3(funct3_ID), .rs1(rs1_ID), .rs2(rs2_ID), .funct7(funct7_ID));   


imm_ext imm_ext(.instr(instr_ID), 
                .imm32s(imm32_ID), .alu_imm32(alu_imm32_ID));

reg_file reg_file(.clk(clk), .rst_(rst_), .wr_en(ctrl_WB.regWrite), .rs1(rs1_ID), .rs2(rs2_ID), .rd(rd_WB), .wbdata(wbdata),
                  .rdata1(rdata1_ID), .rdata2(rdata2_ID));

control_unit ctrl_unit(.opcode(opcode_ID),
                       .ctrl_signals(ctrl_ID));             

// ID-EX Pipeline
id_ex_reg id_ex_reg(.clk(clk), .rst_(rst_), 
                    .pc_plus4_in(pc_plus4_ID), .rdata1_in(rdata1_ID), .rdata2_in(rdata2_ID), .imm32_in(imm32_ID), .rs1_in(rs1_ID), .rs2_in(rs2_ID), .rd_in(rd_ID), 
                    .opcode_in(opcode_ID), .funct3_in(funct3_ID), .funct7_in(funct7_ID), .ctrl_signals_in(ctrl_ID), .alu_imm32_in(alu_imm32_ID),
                    
                    .pc_plus4(pc_plus4_EX), .rdata1(rdata1_EX), .rdata2(rdata2_EX), .imm32(imm32_EX), .rs1(rs1_EX), .rs2(rs2_EX), .rd(rd_EX), 
                    .opcode(opcode_EX), .funct3(funct3_EX), .funct7(funct7_EX), .ctrl_signals(ctrl_EX), .alu_imm32(alu_imm32_EX));


// Execution Stage
alu_control_unit alu_control_unit(.funct3(funct3_EX), .funct7(funct7_EX), .aluOp(ctrl_EX.aluOp),
                                  .operation(operation));
                                  
fwd_unit fwd_unit(.rs1_ID_EX(rs1_EX), .rs2_ID_EX(rs2_EX), .rd_EX_MEM(rd_MEM), .rd_MEM_WB(rd_WB), .regWrite_EX_MEM(ctrl_MEM.regWrite), .regWrite_MEM_WB(ctrl_WB.regWrite),
                  .forward_a(forward_a), .forward_b(forward_b));
                  
                                 

three_mux forward_a_mux(.sel(forward_a), .in_a(rdata1_EX), .in_b(wbdata), .in_c(result_MEM),
                    .out(alu_in_a));
                    
three_mux forward_b_mux(.sel(forward_b), .in_a(rdata2_EX), .in_b(wbdata), .in_c(result_MEM),
                    .out(forward_b_mux_out)); 
                                       
// ALU second operand mux
// alu_imm32 for I type, load and store 
two_mux alu_mux(.sel(ctrl_EX.aluSrc), .in_a(forward_b_mux_out), .in_b(alu_imm32_EX), 
                .out(alu_in_b));
                
                
alu alu(.in_a(alu_in_a), .in_b(alu_in_b), .op(operation),
        .result(result_EX), .zero(zero));
        


                
// EX-MEM Pipeline
// rd (waddr) is the addr of the destination register (X1-X31) for R, I, load instructions
// alu_result is for store addr
// write_data (wdata) is for store data and load data ie.
  
ex_mem_reg ex_mem_reg(.clk(clk), .rst_(rst_),
                      .pc_plus4_in(pc_plus4_EX), .result_in(result_EX), .write_data_in(rdata2_EX), .rd_in(rd_EX),  .zero_in(zero), .ctrl_signals_in(ctrl_EX), .imm32_in(imm32_EX),
                      .pc_plus4(pc_plus4_MEM), .result(result_MEM), .write_data(rdata2_MEM) ,.rd(rd_MEM), .zero(zero_MEM), .ctrl_signals(ctrl_MEM), .imm32(imm32_MEM));
                     
            
            
                
// MEM Stage
data_memory data_memory(.clk(clk),
                        .write_addr(result_MEM), .write_data(rdata2_MEM), .ctrl_signals(ctrl_MEM),
                        .read_data(read_data_MEM));

// MEM-WB Pipeline
mem_wb_reg mem_wb_reg(.clk(clk), .rst_(rst_),
                      .read_data_in(read_data_MEM), .alu_result_in(result_MEM), .rd_in(rd_MEM), .ctrl_signals_in(ctrl_MEM),
                      .read_data(read_data_WB), .alu_result(result_WB), .rd(rd_WB), .ctrl_signals(ctrl_WB));

// Write Back Stage
two_mux wb_mux(.sel(ctrl_WB.memRead), .in_a(result_WB), .in_b(read_data_WB),
               .out(wbdata));
          
          



          
          
               
endmodule
