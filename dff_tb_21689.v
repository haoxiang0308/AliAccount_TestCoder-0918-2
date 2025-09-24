// Testbench for D Flip-Flop
module dff_tb;

    // Internal signals
    reg clk;
    reg rst;
    reg d;
    wire q;

    // Instantiate the D Flip-Flop
    dff uut (
        .clk(clk),
        .rst(rst),
        .d(d),
        .q(q)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // Toggle clock every 5 time units
    end

    // Test sequence
    initial begin
        // Initialize signals
        rst = 1;
        d = 0;
        #10; // Wait for a bit

        // Release reset
        rst = 0;
        #10;

        // Test data input
        d = 1; // Set D to 1
        #10;
        d = 0; // Set D to 0
        #10;
        d = 1; // Set D to 1
        #20; // Wait for a few more clock cycles

        // Assert reset again
        rst = 1;
        #10;

        // De-assert reset and test again
        rst = 0;
        #20;

        // Finish simulation
        $finish;
    end

    // Monitor output
    initial begin
        $monitor("Time: %0t | D: %b | CLK: %b | Q: %b | RST: %b", $time, d, clk, q, rst);
    end

endmodule
