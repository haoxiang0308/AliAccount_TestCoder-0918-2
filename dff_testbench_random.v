// Testbench for D-flipflop module
module d_flipflop_tb;

// Testbench signals
reg clk;
reg reset;
reg d;
wire q;

// Instantiate the D-flipflop module
d_flipflop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q)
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
    $display("Time: %0t ns, Reset=1, D=%b, Q=%b", $time, d, q);
    
    // Release reset and test various inputs
    reset = 0;
    #10;
    $display("Time: %0t ns, Reset=0, D=%b, Q=%b", $time, d, q);
    
    // Test D=1
    d = 1;
    #10;
    $display("Time: %0t ns, Reset=0, D=%b, Q=%b", $time, d, q);
    
    // Test D=0
    d = 0;
    #10;
    $display("Time: %0t ns, Reset=0, D=%b, Q=%b", $time, d, q);
    
    // Test D=1 again
    d = 1;
    #10;
    $display("Time: %0t ns, Reset=0, D=%b, Q=%b", $time, d, q);
    
    // Apply reset again
    reset = 1;
    #10;
    $display("Time: %0t ns, Reset=1, D=%b, Q=%b", $time, d, q);
    
    // Release reset
    reset = 0;
    #10;
    $display("Time: %0t ns, Reset=0, D=%b, Q=%b", $time, d, q);
    
    // Finish simulation
    #20;
    $finish;
end

endmodule