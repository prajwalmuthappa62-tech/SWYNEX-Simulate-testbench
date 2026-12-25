// SWYNEX VLSI Design Internship - Task 03: Simulate Testbench
// Testbench: tb_digital_controller
// Purpose: Verify digital_controller.v against all 16 states (T01-T16)
//          plus edge cases (unknown/missing input and reset override).

`timescale 1ns/1ps

module tb_digital_controller;

    reg clk;
    reg reset;
    reg enable;
    reg input_a;
    reg input_b;
    wire out;

    integer pass_count;
    integer fail_count;
    reg expected;

    // Instantiate Device Under Test (DUT)
    digital_controller dut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .out(out)
    );

    // 10ns clock period (5ns low, 5ns high)
    initial clk = 0;
    always #5 clk = ~clk;

    // Task to apply one test vector and check output after posedge clk
    task apply_test;
        input [23:0] case_id;
        input r_in, e_in, a_in, b_in;
        input exp_out;
        begin
            reset   = r_in;
            enable  = e_in;
            input_a = a_in;
            input_b = b_in;
            expected = exp_out;

            @(posedge clk);
            #1; // Small delay for registered output to settle

            if (out === expected) begin
                $display("[PASS] %0s | rst=%b en=%b a=%b b=%b | expected=%b observed=%b",
                         case_id, reset, enable, input_a, input_b, expected, out);
                pass_count = pass_count + 1;
            end else begin
                $display("[FAIL] %0s | rst=%b en=%b a=%b b=%b | expected=%b observed=%b",
                         case_id, reset, enable, input_a, input_b, expected, out);
                fail_count = fail_count + 1;
            end
        end
    endtask

    initial begin
        pass_count = 0;
        fail_count = 0;

        // Optional VCD waveform dump for GTKWave / EDA Playground
        $dumpfile("tb_digital_controller.vcd");
        $dumpvars(0, tb_digital_controller);

        $display("=== Starting digital_controller Testbench Simulation ===");

        // Exhaustive 16-state verification (T01 - T16)
        apply_test("T01", 0, 0, 0, 0, 0);
        apply_test("T02", 0, 0, 0, 1, 0);
        apply_test("T03", 0, 0, 1, 0, 0);
        apply_test("T04", 0, 0, 1, 1, 0);
        apply_test("T05", 0, 1, 0, 0, 0);
        apply_test("T06", 0, 1, 0, 1, 0);
        apply_test("T07", 0, 1, 1, 0, 0);
        apply_test("T08", 0, 1, 1, 1, 1); // Only active HIGH output state
        apply_test("T09", 1, 0, 0, 0, 0);
        apply_test("T10", 1, 0, 0, 1, 0);
        apply_test("T11", 1, 0, 1, 0, 0);
        apply_test("T12", 1, 0, 1, 1, 0);
        apply_test("T13", 1, 1, 0, 0, 0);
        apply_test("T14", 1, 1, 0, 1, 0);
        apply_test("T15", 1, 1, 1, 0, 0);
        apply_test("T16", 1, 1, 1, 1, 0); // Reset override check

        // Synthetic edge case: missing/unknown input (X) when enabled
        reset   = 0;
        enable  = 1;
        input_a = 1'bx;
        input_b = 1;
        @(posedge clk);
        #1;
        $display("[INFO] EDGE_MISSING | rst=%b en=%b a=%b b=%b | observed=%b (expected X propagation)",
                 reset, enable, input_a, input_b, out);

        $display("=== Simulation Complete: %0d PASSED, %0d FAILED ===", pass_count, fail_count);
        $finish;
    end

endmodule