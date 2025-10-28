// Testbench for D-FlipFlop
`timescale 1ns/1ps

module dff_testbench;
  // Inputs
  reg clk;
  reg reset;
  reg d;
  
  // Outputs
  wire q;
  wire q_bar;
  
  // Instantiate the D-FlipFlop module
  d_flipflop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // 10ns period
  end
  
  // Test sequence
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Apply reset
    #10;
    reset = 0;
    
    // Test different input combinations
    #20;
    d = 1;
    #20;
    d = 0;
    #20;
    d = 1;
    #20;
    d = 0;
    #20;
    
    // Apply reset again
    reset = 1;
    #20;
    reset = 0;
    #20;
    
    // More tests
    d = 1;
    #20;
    d = 0;
    #20;
    
    $display("Test completed!");
    $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time: %0t ns | CLK: %b | RESET: %b | D: %b | Q: %b | Q_BAR: %b", 
             $time, clk, reset, d, q, q_bar);
  end
  
endmodule