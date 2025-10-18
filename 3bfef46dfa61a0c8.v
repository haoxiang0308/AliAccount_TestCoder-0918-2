// Traffic Light Controller using Finite State Machine
// This module implements a traffic light controller with 3 states:
// - RED state: Red light on for 50 cycles
// - GREEN state: Green light on for 50 cycles  
// - YELLOW state: Yellow light on for 10 cycles
//
// The controller automatically transitions between states in the sequence:
// RED -> GREEN -> YELLOW -> RED (repeating)

module traffic_light_fsm (
    input wire clk,        // System clock
    input wire reset,      // Active high reset
    output reg red,        // Red light output
    output reg yellow,     // Yellow light output
    output reg green       // Green light output
);

    // Define states for the FSM
    typedef enum logic [1:0] {
        RED_STATE   = 2'b00,  // Red light state
        GREEN_STATE = 2'b01,  // Green light state
        YELLOW_STATE = 2'b10  // Yellow light state
    } state_t;

    state_t current_state, next_state;

    // Counter to control timing of each state
    reg [7:0] counter;

    // State register - updates state on clock edge
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED_STATE;
            counter <= 8'd0;
        end else begin
            current_state <= next_state;
            // Increment counter in each state
            if (counter < 8'd255) begin
                counter <= counter + 1;
            end else begin
                counter <= 8'd0;
            end
        end
    end

    // Next state logic - determines next state based on current state and counter
    always_comb begin
        case (current_state)
            RED_STATE: begin
                if (counter >= 8'd49)  // Stay in RED for 50 cycles (0-49)
                    next_state = GREEN_STATE;
                else
                    next_state = RED_STATE;
            end
            
            GREEN_STATE: begin
                if (counter >= 8'd49)  // Stay in GREEN for 50 cycles (0-49)
                    next_state = YELLOW_STATE;
                else
                    next_state = GREEN_STATE;
            end
            
            YELLOW_STATE: begin
                if (counter >= 8'd9)   // Stay in YELLOW for 10 cycles (0-9)
                    next_state = RED_STATE;
                else
                    next_state = YELLOW_STATE;
            end
            
            default: next_state = RED_STATE;
        endcase
    end

    // Output logic - sets light outputs based on current state
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            red <= 1'b0;
            yellow <= 1'b0;
            green <= 1'b0;
        end else begin
            case (current_state)
                RED_STATE: begin
                    red <= 1'b1;
                    yellow <= 1'b0;
                    green <= 1'b0;
                end
                
                GREEN_STATE: begin
                    red <= 1'b0;
                    yellow <= 1'b0;
                    green <= 1'b1;
                end
                
                YELLOW_STATE: begin
                    red <= 1'b0;
                    yellow <= 1'b1;
                    green <= 1'b0;
                end
                
                default: begin
                    red <= 1'b0;
                    yellow <= 1'b0;
                    green <= 1'b0;
                end
            endcase
        end
    end

endmodule

// Testbench for traffic light controller
module tb_traffic_light_fsm;
    
    reg clk;
    reg reset;
    wire red;
    wire yellow;
    wire green;
    
    // Instantiate the traffic light controller
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .red(red),
        .yellow(yellow),
        .green(green)
    );
    
    // Generate clock with 10ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Toggle every 5ns for 10ns period
    end
    
    // Initialize and run test
    initial begin
        // Initialize signals
        reset = 1;
        #20;  // Wait for 20ns
        reset = 0;
        
        // Run simulation for 1000ns to see multiple cycles
        #1000;
        
        $display("Simulation completed");
        $finish;
    end
    
    // Monitor signals
    initial begin
        $monitor("Time: %0t | Reset: %b | Red: %b | Yellow: %b | Green: %b | State: %s", 
                 $time, reset, red, yellow, green, 
                 uut.current_state == uut.RED_STATE ? "RED" : 
                 uut.current_state == uut.GREEN_STATE ? "GREEN" : "YELLOW");
    end

endmodule