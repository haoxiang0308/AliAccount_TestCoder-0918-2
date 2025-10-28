// Traffic Light Controller using Finite State Machine
// Designed to control a basic traffic light system with Red, Yellow, Green lights

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // System reset
    output reg [2:0] ns_light, // North-South lights: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] ew_light  // East-West lights: [2]Red, [1]Yellow, [0]Green
);

    // Define states for the traffic light FSM
    typedef enum logic [2:0] {
        NS_GREEN  = 3'b000,  // North-South Green, East-West Red
        NS_YELLOW = 3'b001,  // North-South Yellow, East-West Red
        EW_GREEN  = 3'b010,  // North-South Red, East-West Green
        EW_YELLOW = 3'b011,  // North-South Red, East-West Yellow
        ALL_RED   = 3'b100   // All Red (safety state)
    } state_t;

    state_t current_state, next_state;

    // Counter for timing control
    reg [23:0] counter;  // 24-bit counter for longer timing
    parameter NS_GREEN_TIME = 24'd5000000;  // Time for NS Green (adjust for simulation)
    parameter NS_YELLOW_TIME = 24'd1000000; // Time for NS Yellow
    parameter EW_GREEN_TIME = 24'd5000000;  // Time for EW Green
    parameter EW_YELLOW_TIME = 24'd1000000; // Time for EW Yellow
    parameter ALL_RED_TIME = 24'd500000;    // Time for All Red

    // State register - updates state on clock edge
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= NS_GREEN;
            counter <= 24'd0;
        end
        else begin
            current_state <= next_state;
            // Reset counter when changing states
            if (current_state != next_state) begin
                counter <= 24'd0;
            end
            // Increment counter in each cycle
            else begin
                counter <= counter + 1;
            end
        end
    end

    // Next state logic - determines next state based on current state and timer
    always_comb begin
        case (current_state)
            NS_GREEN: begin
                if (counter >= NS_GREEN_TIME)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
            end
            NS_YELLOW: begin
                if (counter >= NS_YELLOW_TIME)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
            end
            EW_GREEN: begin
                if (counter >= EW_GREEN_TIME)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
            end
            EW_YELLOW: begin
                if (counter >= EW_YELLOW_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = EW_YELLOW;
            end
            default: next_state = NS_GREEN;  // Default to NS_GREEN
        endcase
    end

    // Output logic - sets the light values based on current state
    always_comb begin
        // Default values (all lights off)
        ns_light = 3'b000;
        ew_light = 3'b000;

        case (current_state)
            NS_GREEN: begin
                ns_light = 3'b001;  // NS Green ON
                ew_light = 3'b100;  // EW Red ON
            end
            NS_YELLOW: begin
                ns_light = 3'b010;  // NS Yellow ON
                ew_light = 3'b100;  // EW Red ON
            end
            EW_GREEN: begin
                ns_light = 3'b100;  // NS Red ON
                ew_light = 3'b001;  // EW Green ON
            end
            EW_YELLOW: begin
                ns_light = 3'b100;  // NS Red ON
                ew_light = 3'b010;  // EW Yellow ON
            end
            ALL_RED: begin
                ns_light = 3'b100;  // NS Red ON
                ew_light = 3'b100;  // EW Red ON
            end
            default: begin
                ns_light = 3'b100;  // NS Red ON (safety default)
                ew_light = 3'b100;  // EW Red ON (safety default)
            end
        endcase
    end

endmodule

// Testbench for traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] ns_light;
    wire [2:0] ew_light;

    // Instantiate the traffic light module
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );

    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time unit period
    end

    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        #20;
        reset = 0;

        // Run simulation for multiple cycles
        #150000000;  // Run for a long time to see multiple cycles
        
        $display("Simulation finished");
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t | NS Lights: %b (R=%b Y=%b G=%b) | EW Lights: %b (R=%b Y=%b G=%b)",
                 $time, 
                 ns_light, ns_light[2], ns_light[1], ns_light[0],
                 ew_light, ew_light[2], ew_light[1], ew_light[0]);
    end

endmodule