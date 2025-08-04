`ifndef CPU_PKG_SV
`define CPU_PKG_SV

package cpu_pkg;

typedef enum logic [3:0] {
  ALU_ADD  = 4'b0000,
  ALU_SUB  = 4'b1000,
  ALU_AND  = 4'b0111,
  ALU_OR   = 4'b0110,
  ALU_XOR  = 4'b0100,
  ALU_SLL  = 4'b0001, // << shift left logical, equivlent to shift left arithmetic
  ALU_SRL  = 4'b0101, // >> shift right logical
  ALU_SRA  = 4'b1101, // >>> shift right arithmetic
  ALU_SLT  = 4'b0010, // set less than
  ALU_SLTU = 4'b0011  // set less than unsigned
} ALUOPs_t;


typedef struct packed {
    logic regWrite; // write to reg
    logic memRead;  // fetch memory 
    logic memWrite; // write memory
    logic mem2Reg;  // write back mux sel 0 from ALU, 1 from mem
    logic aluSrc;   // 0 for rdata2, 1 for imm32
    logic branch;   // branch
    logic jump;     // jump to immediate addr
    logic[1:0] aluOp; // 00 for ld/st, 01 for branch, 10 for r type, 11 for i type
} CTRL_SIGNALs_t;


typedef struct packed {
  logic [31:0] I, S, B, J;
} IMM32s_t;

endpackage

`endif


