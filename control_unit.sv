`include "cpu_pkg.sv"
import cpu_pkg::*;

module control_unit(
    input logic[6:0] opcode,
    output CTRL_SIGNALs_t ctrl_signals
   
);
timeunit 1ns;
timeprecision 100ps;

always_comb begin
ctrl_signals = '{default:0};
    unique case(opcode) 
        // R type
        7'b0110011: ctrl_signals = '{
            regWrite : 1,
            memRead : 0,
            memWrite : 0,
            mem2Reg : 0,
            aluSrc : 0,
            branch : 0,
            jump : 0,
            aluOp : 2'b10
        };
        // I type: imm32
        7'b0010011: ctrl_signals = '{
            regWrite : 1,
            memRead : 0,
            memWrite : 0,
            mem2Reg : 0,
            aluSrc : 1,
            branch : 0,
            jump : 0,
            aluOp : 2'b11
        };
        // load
        7'b0000011: ctrl_signals = '{
            regWrite : 1,
            memRead : 1,
            memWrite : 0,
            mem2Reg : 1,
            aluSrc : 1,
            branch : 0,
            jump : 0,
            aluOp : 2'b00
        };
        // store
        7'b0100011: ctrl_signals = '{
            regWrite : 0,
            memRead : 0,
            memWrite : 1,
            mem2Reg : 'x,
            aluSrc : 1,
            branch : 0,
            jump : 0,
            aluOp : 2'b00    
        };
        // branches
        7'b1100011: ctrl_signals = '{
            regWrite : 0,
            memRead : 0,
            memWrite : 0,
            mem2Reg : 'x,
            aluSrc : 0,
            branch : 1,
            jump : 0,
            aluOp : 2'b01
        };
        //jump
        7'b1101111: ctrl_signals = '{
            regWrite : 1,
            memRead : 0,
            memWrite : 0,
            mem2Reg : 'x,
            aluSrc : 'x,
            branch : 0,
            jump : 1,
            aluOp : 2'b00
        };       
    endcase
end



endmodule
