// Traffic Light Controller using Finite State Machine
// This module implements a traffic light controller with the following sequence:
// Green -> Yellow -> Red -> Green (for main road)
// With appropriate timing for each state

module traffic_light_controller (
    input wire clk,           // System clock
    input wire reset,         // System reset
    output reg [2:0] main_light,  // Main road: 3'b001=Green, 3'b010=Yellow, 3'b100=Red
    output reg [2:0] side_light   // Side road: 3'b001=Green, 3'b010=Yellow, 3'b100=Red
);

    // Define states for the FSM
    parameter IDLE = 3'b000;
    parameter MAIN_GREEN = 3'b001;
    parameter MAIN_YELLOW = 3'b010;
    parameter MAIN_RED = 3'b011;
    parameter SIDE_GREEN = 3'b100;
    parameter SIDE_YELLOW = 3'b101;
    
    // Counter parameters for timing (assuming 1Hz clock for demonstration)
    // In a real implementation, these would be adjusted for actual timing requirements
    parameter GREEN_TIME = 20;   // Time for green light (in clock cycles)
    parameter YELLOW_TIME = 5;   // Time for yellow light (in clock cycles)
    parameter RED_TIME = 25;     // Time for red light (in clock cycles)
    
    reg [3:0] state;             // Current state of the FSM
    reg [31:0] counter;          // Counter for timing control
    
    // Next state logic and counter
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= IDLE;
            counter <= 0;
            main_light <= 3'b100;  // Start with red for main, green for side
            side_light <= 3'b001;
        end else begin
            case (state)
                IDLE: begin
                    // Initialize to main red, side green
                    main_light <= 3'b100;  // Red
                    side_light <= 3'b001;  // Green
                    counter <= 0;
                    state <= SIDE_GREEN;
                end
                
                MAIN_GREEN: begin
                    main_light <= 3'b001;  // Green
                    side_light <= 3'b100;  // Red
                    if (counter < GREEN_TIME - 1) begin
                        counter <= counter + 1;
                    end else begin
                        counter <= 0;
                        state <= MAIN_YELLOW;
                    end
                end
                
                MAIN_YELLOW: begin
                    main_light <= 3'b010;  // Yellow
                    side_light <= 3'b100;  // Red
                    if (counter < YELLOW_TIME - 1) begin
                        counter <= counter + 1;
                    end else begin
                        counter <= 0;
                        state <= MAIN_RED;
                    end
                end
                
                MAIN_RED: begin
                    main_light <= 3'b100;  // Red
                    side_light <= 3'b100;  // Red (during transition)
                    if (counter < 2) begin  // Brief all-red for safety
                        counter <= counter + 1;
                    end else begin
                        counter <= 0;
                        state <= SIDE_GREEN;
                    end
                end
                
                SIDE_GREEN: begin
                    main_light <= 3'b100;  // Red
                    side_light <= 3'b001;  // Green
                    if (counter < GREEN_TIME - 1) begin
                        counter <= counter + 1;
                    end else begin
                        counter <= 0;
                        state <= SIDE_YELLOW;
                    end
                end
                
                SIDE_YELLOW: begin
                    main_light <= 3'b100;  // Red
                    side_light <= 3'b010;  // Yellow
                    if (counter < YELLOW_TIME - 1) begin
                        counter <= counter + 1;
                    end else begin
                        counter <= 0;
                        state <= MAIN_GREEN;
                    end
                end
                
                default: begin
                    state <= IDLE;
                    counter <= 0;
                    main_light <= 3'b100;  // Red
                    side_light <= 3'b001;  // Green
                end
            endcase
        end
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_controller;
    reg clk;
    reg reset;
    wire [2:0] main_light;
    wire [2:0] side_light;
    
    // Instantiate the traffic light controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .main_light(main_light),
        .side_light(side_light)
    );
    
    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period (1Hz equivalent if timeunit is 1s)
    end
    
    // Initialize and run test
    initial begin
        $display("Time, Main Light, Side Light");
        $monitor("%0t, %b, %b", $time, main_light, side_light);
        
        reset = 1;
        #10;
        reset = 0;
        
        // Run simulation for a number of cycles
        #500;
        
        $finish;
    end
endmodule