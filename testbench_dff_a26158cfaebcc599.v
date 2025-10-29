// Testbench for D Flip-Flop
module testbench_dff;
    reg clk;
    reg reset;
    reg d;
    wire q;

    // Instantiate the D Flip-Flop module
    dff uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );

    // Generate clock signal
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Toggle clock every 5 time units
    end

    // Apply test vectors
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Wait for a few clock cycles with reset active
        #15;
        
        // Release reset
        reset = 0;
        
        // Test various input combinations
        #10 d = 1;  // Set d to 1
        #10 d = 0;  // Set d to 0
        #10 d = 1;  // Set d to 1 again
        #10 d = 0;  // Set d to 0 again
        
        // End simulation
        #20 $finish;
    end

    // Monitor signals
    initial begin
        $monitor("Time: %0t, CLK: %b, RESET: %b, D: %b, Q: %b", $time, clk, reset, d, q);
    end
endmodule