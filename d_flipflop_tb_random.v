// Testbench for a D Flip-Flop
// Assumes the D flip-flop module is named 'd_flipflop' with ports clk, d, q, q_bar

`timescale 1ns / 1ps

module d_flipflop_testbench;
    // Declare signals
    reg clk;
    reg d;
    wire q;
    wire q_bar;

    // Instantiate the D Flip-Flop module under test (replace 'd_flipflop' with actual module name if different)
    d_flipflop uut (
        .clk(clk),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Generate clock signal (50% duty cycle)
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // Toggle clk every 5 time units -> Period = 10ns
    end

    // Initialize test sequence
    initial begin
        // Initialize inputs
        d = 0;

        // Monitor outputs
        $monitor("Time: %0t ns | D: %b | Q: %b | Q_bar: %b", $time, d, q, q_bar);

        // Apply test vectors
        // Initial state
        #10; // Wait for one clock period

        d = 1; // Set D to 1
        #10; // Wait for one clock period, Q should change on the next rising edge

        d = 0; // Set D to 0
        #10; // Wait for one clock period, Q should change on the next rising edge

        d = 1; // Set D to 1
        #20; // Wait for two clock periods

        // Finish simulation
        $finish;
    end

endmodule