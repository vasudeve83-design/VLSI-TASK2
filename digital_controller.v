// Task 02: Reset-controlled enabled AND logic
// Synthesizable combinational Verilog (IEEE 1364-2001 compatible).
module digital_controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire output_y
);
    // Active-high reset has priority and forces output low.
    assign output_y = (~reset) & enable & input_a & input_b;
endmodule
