// Traffic Light Controller using Finite State Machine
// Designed to control a simple traffic light system with RED, YELLOW, GREEN lights

module traffic_light_controller (
    input clk,          // System clock
    input reset,        // Reset signal
    output reg [2:0] NS_lights,  // North-South lights (Red, Yellow, Green)
    output reg [2:0] EW_lights   // East-West lights (Red, Yellow, Green)
);

    // Define states for the traffic light FSM
    typedef enum reg [2:0] {
        NS_GREEN  = 3'b000,  // North-South Green, East-West Red
        NS_YELLOW = 3'b001,  // North-South Yellow, East-West Red
        EW_GREEN  = 3'b010,  // North-South Red, East-West Green
        EW_YELLOW = 3'b011,  // North-South Red, East-West Yellow
        ALL_RED   = 3'b100   // All Red (safety state)
    } state_t;

    state_t current_state, next_state;

    // Counter for timing control
    reg [23:0] counter;  // 24-bit counter for longer timing periods
    parameter NS_GREEN_TIME = 24'd5000000;   // Time for NS Green (adjust as needed)
    parameter NS_YELLOW_TIME = 24'd1000000;  // Time for NS Yellow
    parameter EW_GREEN_TIME = 24'd5000000;   // Time for EW Green
    parameter EW_YELLOW_TIME = 24'd1000000;  // Time for EW Yellow
    parameter ALL_RED_TIME = 24'd500000;     // Time for All Red

    // State register - synchronous reset
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= NS_GREEN;
            counter <= 24'd0;
        end else begin
            current_state <= next_state;
            if (next_state != current_state) begin
                counter <= 24'd0;  // Reset counter when changing states
            end else begin
                counter <= counter + 24'd1;  // Increment counter
            end
        end
    end

    // Next state logic
    always @(*) begin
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
            ALL_RED: begin
                if (counter >= ALL_RED_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = ALL_RED;
            end
            default: next_state = NS_GREEN;
        endcase
    end

    // Output logic - set the traffic lights based on current state
    always @(*) begin
        case (current_state)
            NS_GREEN: begin
                NS_lights = 3'b001;  // NS Green ON
                EW_lights = 3'b100;  // EW Red ON
            end
            NS_YELLOW: begin
                NS_lights = 3'b010;  // NS Yellow ON
                EW_lights = 3'b100;  // EW Red ON
            end
            EW_GREEN: begin
                NS_lights = 3'b100;  // NS Red ON
                EW_lights = 3'b001;  // EW Green ON
            end
            EW_YELLOW: begin
                NS_lights = 3'b100;  // NS Red ON
                EW_lights = 3'b010;  // EW Yellow ON
            end
            ALL_RED: begin
                NS_lights = 3'b100;  // NS Red ON
                EW_lights = 3'b100;  // EW Red ON
            end
            default: begin
                NS_lights = 3'b100;  // NS Red ON (safe default)
                EW_lights = 3'b100;  // EW Red ON (safe default)
            end
        endcase
    end

endmodule

// Testbench for traffic light controller
module tb_traffic_light_controller;
    reg clk;
    reg reset;
    wire [2:0] NS_lights;
    wire [2:0] EW_lights;

    // Instantiate the traffic light controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .NS_lights(NS_lights),
        .EW_lights(EW_lights)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period
    end

    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        #20;
        reset = 0;

        // Run simulation for several cycles
        #50000000;  // Run for a long time to see multiple cycles
        $display("Simulation completed");
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time=%0t NS_lights=%b EW_lights=%b State=%s", 
                 $time, NS_lights, EW_lights, uut.current_state);
    end

endmodule