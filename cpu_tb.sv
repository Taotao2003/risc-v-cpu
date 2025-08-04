`timescale 1ns/100ps
module cpu_tb;


initial
    $timeformat( -9, 0, " ns");
    
    
logic clk, rst_;

cpu dut(.clk(clk), .rst_(rst_));

// Clock Generator
initial begin
    clk = 0;
    forever #5 clk = ~clk; // period is 10ns
end

// Reset Pulse
initial begin
    rst_ = 0;
    #10;
    rst_ = 1;
end


// Initialize Memory
initial begin
  // Fill memory with NOPs
  for (int i = 0; i < 255; i++)
    dut.instru_memory.MEMORY[i] = 32'h00000013;
  //Write the memory with actual instructions
  $readmemh("test01_arithmetic.mem", dut.instru_memory.MEMORY);
end

//initial begin
//  $display("INSTRUCTION MEMORY");
//  for (int i = 0; i < 9; i++) begin
//    $display("  imem[%0d] = 0x%0h", i, dut.instru_memory.MEMORY[i]);
//  end
//end


// Check for Immediates
//always_ff @(posedge clk) begin
//    if (rst_) begin
//        if (dut.opcode_ID !== 7'b0000000 && dut.instr_ID == 32'h00102423) begin
//            $display("ID-stage immediates @%0t:", $time);
//            $display("I = %0d", dut.imm_ext.imm32s.I);
//            $display("S = %0d", dut.imm_ext.imm32s.S);
//            $display("B = %0d", dut.imm_ext.imm32s.B);
//            $display("J = %0d", dut.imm_ext.imm32s.J);
//            $display("ALU-input immediate = %0d", dut.imm_ext.alu_imm32);
//        end
//    end
//end

// EX Debug
always_ff @(posedge clk) begin
    if (rst_) begin
      $display("EX @%0t |  PC=0x%02d | INSTR=%0h opcode=%b| rs1=%0h rs2=%0h rd=%0d | alu_imm32=%0d |in_a=%0d in_b=%0d result=%0d",
               $time,
               dut.PC,
               dut.instr_ID,
               dut.opcode_EX,
               dut.rs1_EX,
               dut.rs2_EX,
               dut.rd_EX,
               dut.alu_imm32_EX,
               dut.alu_in_a,
               dut.alu_in_b,
               dut.result_EX,
      );
    end
end

// MEM Debug
//always_ff @(posedge clk) begin
//    if (rst_ /*&& dut.ctrl_MEM.memWrite*/ )begin
//        $display("MEM @%0t | PC=0x%02d | INSTR=%0h | result(write_addr)=%0d | rdata2_MEM(write_data)=%0d",
//                $time,
//                dut.PC,                 
//                dut.instr_ID,
//                dut.result_MEM,          
//                dut.rdata2_MEM         
//      );
//    end
//end



// Run CPU
initial begin
    repeat (13-1) @(posedge clk);
    
    $display("    x1 = %0d (should be 10)", dut.reg_file.REGSISTERS[1]);
    $display("    x2 = %0d (should be 11)", dut.reg_file.REGSISTERS[2]);
    $display("    x3 = %0d (should be 21)", dut.reg_file.REGSISTERS[3]);
    
//    $display("  x1 = %0d (should be 42)", dut.reg_file.REGSISTERS[1]);
//    $display("  x2 = %0d (should be 42)", dut.reg_file.REGSISTERS[2]);
//    $display("  x3 = %0d (should be 84)", dut.reg_file.REGSISTERS[3]);

    // (Optional) Check that data memory at address 8 holds 42
    // word-index = addr>>2 = 8>>2 = 2
//    $display("*** Data Memory ***");
//    $display("MEM[2] = %0d (should be 42)", dut.data_memory.MEMORY[2]);


    $finish;
end

endmodule




