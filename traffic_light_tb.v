// Testbench for Traffic Light Controller
`timescale 1ns/1ps

module traffic_light_tb();

    reg clk;
    reg reset;
    wire [2:0] ns_light;
    wire [2:0] ew_light;
    
    // Instantiate the traffic light controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    // Clock generation - 50MHz (20ns period)
    initial begin
        clk = 0;
        forever #10 clk = ~clk;  // Toggle every 10ns (20ns period = 50MHz)
    end
    
    // Test sequence
    initial begin
        $display("Time\tNS_Light\tEW_Light\tState Description");
        $display("----\t--------\t--------\t---------------");
        
        reset = 1;
        #50 reset = 0;
        
        // Run simulation for 200 seconds of simulated time (200 * 1s intervals)
        #4000000000;  // 200 seconds at 50MHz clock
        
        $finish;
    end
    
    // Monitor outputs
    always @(posedge clk) begin
        if (!reset) begin
            $display($time, "\t", ns_light, "\t\t", ew_light, "\t\t", 
                     ns_light == 3'b100 && ew_light == 3'b001 ? "NS Red, EW Green" :
                     ns_light == 3'b010 && ew_light == 3'b100 ? "NS Yellow, EW Red" :
                     ns_light == 3'b001 && ew_light == 3'b100 ? "NS Green, EW Red" :
                     ns_light == 3'b110 && ew_light == 3'b001 ? "NS Red+Yellow, EW Green" :
                     ns_light == 3'b001 && ew_light == 3'b110 ? "NS Green, EW Red+Yellow" :
                     ns_light == 3'b100 && ew_light == 3'b010 ? "NS Red, EW Yellow" : "Other");
        end
    end

endmodule