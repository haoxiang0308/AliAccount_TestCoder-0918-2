// Testbench for Traffic Light FSM
module traffic_light_tb;

    reg clk;
    reg reset;
    wire [2:0] main_light;
    wire [2:0] cross_light;

    // Instantiate the traffic light FSM
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .main_light(main_light),
        .cross_light(cross_light)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time unit period
    end

    // Test sequence
    initial begin
        $display("Time, Main Light (R Y G), Cross Light (R Y G)");
        $monitor("%0t, Main: %b, Cross: %b", $time, main_light, cross_light);
        
        // Initialize
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for a few cycles to observe state transitions
        #10000000;  // Run for a long enough time to see multiple cycles
        
        $finish;
    end

endmodule