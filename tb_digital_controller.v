`timescale 1ns/1ps
module tb_digital_controller;
    reg reset, enable, input_a, input_b;
    wire output_y;
    integer errors = 0;

    digital_controller dut (
        .reset(reset), .enable(enable),
        .input_a(input_a), .input_b(input_b),
        .output_y(output_y)
    );

    task check;
        input expected;
        input [8*48-1:0] label;
        begin
            #1;
            if (output_y !== expected) begin
                $display("FAIL %0s expected=%b observed=%b", label, expected, output_y);
                errors = errors + 1;
            end else begin
                $display("PASS %0s expected=%b observed=%b", label, expected, output_y);
            end
        end
    endtask

    initial begin
        // Representative normal case: all gates permit output.
        reset=0; enable=1; input_a=1; input_b=1; check(1'b1, "normal_enabled_all_ones");

        // Missing/unknown input: four-state simulation should propagate X.
        reset=0; enable=1; input_a=1; input_b=1'bx;
        #1;
        if (output_y !== 1'bx) begin
            $display("FAIL missing_input expected=x observed=%b", output_y);
            errors = errors + 1;
        end else $display("PASS missing_input expected=x observed=x");

        // Constraint violation: reset is unknown (inputs are required to be binary).
        reset=1'bx; enable=1; input_a=1; input_b=1;
        #1;
        if (output_y !== 1'bx) begin
            $display("FAIL non_binary_reset expected=x observed=%b", output_y);
            errors = errors + 1;
        end else $display("PASS non_binary_reset expected=x observed=x");

        if (errors == 0) $display("SUMMARY: ALL TESTS PASSED");
        else $display("SUMMARY: %0d TEST(S) FAILED", errors);
        $finish;
    end
endmodule
