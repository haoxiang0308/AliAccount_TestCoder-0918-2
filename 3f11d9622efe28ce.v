// Testbench for D-Flip-Flop
`timescale 1ns / 1ps

module dff_testbench_random;
  
  // Inputs
  reg clk;
  reg reset;
  reg d;
  
  // Outputs
  wire q;
  wire q_bar;
  
  // Instantiate the D-Flip-Flop module
  dff uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation - 10ns period (100MHz)
  initial begin
    clk = 0;
    forever #5 clk = ~clk;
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
    #10 d = 1;
    #20 d = 0;
    #20 d = 1;
    #20 d = 0;
    #20 d = 1;
    
    // Apply reset again
    #10 reset = 1;
    #10 reset = 0;
    
    // Continue testing
    #10 d = 1;
    #20 d = 0;
    
    // End simulation
    #30 $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time=%0t | Reset=%b | D=%b | Q=%b | Q_bar=%b", $time, reset, d, q, q_bar);
  end

endmodule

// Basic D-Flip-Flop module for testing
module dff (
  input clk,
  input reset,
  input d,
  output reg q,
  output wire q_bar
);

  assign q_bar = ~q;

  always @(posedge clk or posedge reset) begin
    if (reset)
      q <= 0;
    else
      q <= d;
  end

endmodule