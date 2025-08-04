module reg_file(
    input logic clk, rst_,
    input logic wr_en,
    input logic [4:0] rs1, rs2, rd,
    input logic [31:0] wbdata,
    
    output logic[31:0] rdata1, rdata2
    
);
timeunit 1ns;
timeprecision 100ps;

// internal general purpose registers (X0-X31)
logic [31:0] REGSISTERS [31:0];

// synchronous write, to prevent race conditions. 
// reset all regs to zero 
always_ff @(posedge clk or negedge rst_) begin
    if (!rst_) begin
        for (int i = 0; i < 31; i++)
            REGSISTERS[i] <= 32'h0;
    end else if (wr_en && (rd != '0)) // forces x0 remains zero
            REGSISTERS[rd] <= wbdata;
    end

// asynchronous read
always_comb begin
    // reads x0 returns 0 unconditionally
    rdata1 = (rs1 == 5'b0) ? '0 : REGSISTERS[rs1];
    rdata2 = (rs2 == 5'b0) ? '0 : REGSISTERS[rs2];
end

endmodule
