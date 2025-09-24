// Testbench for a D Flip-Flop
`timescale 1ns / 1ps

module dff_testbench;
  reg clk, rst, d;
  wire q, q_bar;

  // Instantiate the D Flip-Flop module
  dff uut (
    .clk(clk),
    .rst(rst),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );

  // Generate clock
  initial begin
    clk = 0;
    forever #5 clk = ~clk; // 10ns period
  end

  // Test sequence
  initial begin
    // Initialize
    rst = 1;
    d = 0;
    #10;
    rst = 0; // Release reset

    // Test data
    d = 1; #10;
    d = 0; #10;
    d = 1; #10;
    d = 0; #10;

    // End simulation
    #20;
    $finish;
  end

  // Monitor outputs
  initial begin
    $monitor("Time: %0t, D: %b, Q: %b, Q_bar: %b", $time, d, q, q_bar);
  end

endmodule