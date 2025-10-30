// Testbench for D Flip-Flop
module dff_testbench;
  
  // Declare inputs and outputs
  reg clk;
  reg reset;
  reg d;
  wire q, q_bar;
  
  // Instantiate the D Flip-Flop module
  d_flip_flop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Generate clock with 10 time units period
  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end
  
  // Apply test vectors
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Reset the flip-flop
    #10;
    reset = 0;
    
    // Test different input combinations
    #10;
    d = 1;
    
    #10;
    d = 0;
    
    #10;
    d = 1;
    
    #10;
    reset = 1;
    
    #10;
    reset = 0;
    d = 1;
    
    #10;
    d = 0;
    
    // End simulation
    #20;
    $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time: %0t | CLK: %b | RESET: %b | D: %b | Q: %b | Q_BAR: %b", 
             $time, clk, reset, d, q, q_bar);
  end

endmodule