// Testbench for D Flip-Flop
module test_d_flip_flop;

    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Outputs
    wire q;
    wire q_bar;

    // Instantiate the D Flip-Flop module
    d_flip_flop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation - 10 time units period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Toggle clk every 5 time units
    end

    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        d = 0;
        #10;
        
        // Release reset
        reset = 0;
        #10;
        
        // Test different input values
        $display("Time\tD\tQ\tQ_bar");
        $display("%0t\t%b\t%b\t%b", $time, d, q, q_bar);
        
        // Apply different inputs and observe outputs
        d = 1;
        #10;
        $display("%0t\t%b\t%b\t%b", $time, d, q, q_bar);
        
        d = 0;
        #10;
        $display("%0t\t%b\t%b\t%b", $time, d, q, q_bar);
        
        d = 1;
        #10;
        $display("%0t\t%b\t%b\t%b", $time, d, q, q_bar);
        
        d = 1;  // Same value should not change output on next clock
        #10;
        $display("%0t\t%b\t%b\t%b", $time, d, q, q_bar);
        
        // Test reset
        reset = 1;
        #10;
        $display("%0t\t%b\t%b\t%b", $time, d, q, q_bar);
        
        reset = 0;
        #10;
        $display("%0t\t%b\t%b\t%b", $time, d, q, q_bar);
        
        // Finish simulation
        #20;
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("At time %0t: clk = %b, reset = %b, d = %b, q = %b, q_bar = %b", 
                 $time, clk, reset, d, q, q_bar);
    end

endmodule