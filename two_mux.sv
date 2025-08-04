module two_mux  #(parameter WIDTH = 32)(
    input sel,
    input logic[WIDTH-1:0] in_a, in_b,
    output [WIDTH-1:0] out
);
timeunit 1ns;
timeprecision 100ps;

assign out = sel ? in_b : in_a;

endmodule
