// Traffic Light Controller using Finite State Machine
// This module implements a traffic light system with 4 states:
// - RED (for main road)
// - GREEN (for main road)
// - YELLOW (for main road)
// - RED_STAGGER (for cross road)

module traffic_light_fsm (
    input clk,           // System clock
    input reset,         // System reset
    output reg [2:0] main_light,    // Main road light: [2] Red, [1] Yellow, [0] Green
    output reg [2:0] cross_light   // Cross road light: [2] Red, [1] Yellow, [0] Green
);

    // Define states
    parameter RED_STATE      = 3'b000;
    parameter GREEN_STATE    = 3'b001;
    parameter YELLOW_STATE   = 3'b010;
    parameter RED_STAGGER_STATE = 3'b011;

    // Internal state register
    reg [2:0] current_state, next_state;

    // Timer for controlling state duration
    reg [23:0] timer;  // 24-bit timer for longer delays
    parameter RED_TIME = 24'd5000000;      // Time for red light (adjust as needed)
    parameter GREEN_TIME = 24'd3000000;    // Time for green light
    parameter YELLOW_TIME = 24'd1000000;   // Time for yellow light
    parameter STAGGER_TIME = 24'd500000;   // Time for stagger period

    // State register - updates state on clock edge
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED_STATE;
            timer <= 24'd0;
        end
        else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                timer <= 24'd0;  // Reset timer when state changes
            end
            else begin
                timer <= timer + 24'd1;  // Increment timer
            end
        end
    end

    // Next state logic - determines next state based on current state and timer
    always @(*) begin
        case (current_state)
            RED_STATE: begin
                if (timer >= RED_TIME)
                    next_state = GREEN_STATE;
                else
                    next_state = RED_STATE;
            end
            
            GREEN_STATE: begin
                if (timer >= GREEN_TIME)
                    next_state = YELLOW_STATE;
                else
                    next_state = GREEN_STATE;
            end
            
            YELLOW_STATE: begin
                if (timer >= YELLOW_TIME)
                    next_state = RED_STAGGER_STATE;
                else
                    next_state = YELLOW_STATE;
            end
            
            RED_STAGGER_STATE: begin
                if (timer >= STAGGER_TIME)
                    next_state = RED_STATE;
                else
                    next_state = RED_STAGGER_STATE;
            end
            
            default: next_state = RED_STATE;
        endcase
    end

    // Output logic - sets the light values based on current state
    always @(*) begin
        case (current_state)
            RED_STATE: begin
                main_light = 3'b100;   // Main road red
                cross_light = 3'b001;  // Cross road green
            end
            
            GREEN_STATE: begin
                main_light = 3'b001;   // Main road green
                cross_light = 3'b100;  // Cross road red
            end
            
            YELLOW_STATE: begin
                main_light = 3'b010;   // Main road yellow
                cross_light = 3'b100;  // Cross road red
            end
            
            RED_STAGGER_STATE: begin
                main_light = 3'b100;   // Main road red
                cross_light = 3'b010;  // Cross road yellow
            end
            
            default: begin
                main_light = 3'b100;   // Default to main road red
                cross_light = 3'b100;  // Default to cross road red (safety)
            end
        endcase
    end

endmodule