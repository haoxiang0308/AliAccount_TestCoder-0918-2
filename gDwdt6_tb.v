// Testbench for D Flip-Flop
`timescale 1ns / 1ps

module dff_tb;

// Declare signals for testing
reg clk;
reg rst_n;
reg d;
wire q;

// Instantiate the DFF module
dff uut (
    .clk(clk),
    .rst_n(rst_n),
    .d(d),
    .q(q)
);

// Clock generation
always #5 clk = ~clk;

// Test procedure
initial begin
    // Initialize signals
    clk = 0;
    rst_n = 0;
    d = 0;
    
    // Display initial values
    $display("Time\tclk\trst_n\td\tq");
    $monitor("%0t\t%b\t%b\t%b\t%b", $time, clk, rst_n, d, q);
    
    // Release reset
    #15 rst_n = 1;
    
    // Apply test vectors
    #10 d = 1;
    #10 d = 0;
    #10 d = 1;
    #10 d = 0;
    
    // Finish simulation
    #10 $finish;
end

endmodule