// Testbench for D Flip-Flop
module tb_d_flip_flop;

    // Internal signals for testbench
    reg clk;
    reg rst_n;
    reg d;
    wire q;

    // Instantiate the D Flip-Flop module
    d_flip_flop uut (
        .clk(clk),
        .rst_n(rst_n),
        .d(d),
        .q(q)
    );

    // Clock generation: 10 time units period
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // Toggle clk every 5 time units
    end

    // Test sequence
    initial begin
        // Initialize signals
        rst_n = 0;
        d = 0;
        #10; // Wait for a bit

        // Release reset
        rst_n = 1;
        #10;

        // Test data changes
        d = 1; #10;
        d = 0; #10;
        d = 1; #10;
        d = 0; #8; // Change data not aligned with clock edge

        // Assert reset again
        rst_n = 0; #10;
        rst_n = 1; #10;

        // Final test
        d = 1; #10;

        // Finish simulation
        $finish;
    end

    // Monitor output
    initial begin
        $monitor("Time: %0t, rst_n: %b, d: %b, q: %b", $time, rst_n, d, q);
    end

endmodule