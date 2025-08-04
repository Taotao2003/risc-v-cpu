module three_mux #(parameter WIDTH = 32)(
    input logic[1:0] sel,
    input logic[WIDTH-1:0] in_a, in_b, in_c,
    
    output logic[WIDTH-1:0] out
);
timeunit 1ns;
timeprecision 100ps;

always_comb begin
    case(sel)
        2'b00: out = in_a;
        2'b01: out = in_b;
        2'b10: out = in_c;
 
    endcase

end


endmodule
