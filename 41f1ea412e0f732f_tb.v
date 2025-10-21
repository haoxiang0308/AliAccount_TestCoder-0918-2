// Testbench for D Flip-Flop
`timescale 1ns/1ps

module d_flipflop_tb;

    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Outputs
    wire q;
    wire q_bar;

    // Instantiate the D Flip-Flop module
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation - 10ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Toggle clk every 5ns (10ns period)
    end

    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Apply reset
        #10;
        $display("Time: %0t ns, Reset=1, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        // Release reset
        reset = 0;
        #10;
        $display("Time: %0t ns, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        // Test with D = 0
        d = 0;
        #10;
        $display("Time: %0t ns, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        // Test with D = 1
        d = 1;
        #10;
        $display("Time: %0t ns, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        // Test with D = 0 again
        d = 0;
        #10;
        $display("Time: %0t ns, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        // More tests
        d = 1;
        #10;
        $display("Time: %0t ns, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        d = 0;
        #10;
        $display("Time: %0t ns, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        d = 1;
        #10;
        $display("Time: %0t ns, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        // Finish simulation
        #20;
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t ns, CLK=%b, Reset=%b, D=%b, Q=%b, Q_bar=%b", $time, clk, reset, d, q, q_bar);
    end

endmodule