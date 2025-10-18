// Traffic Light Controller using Finite State Machine
// Designed for a simple intersection with two roads (North-South and East-West)

module traffic_light_controller (
    input wire clk,           // System clock
    input wire reset,         // Reset signal
    input wire sensor_ns,     // Traffic sensor for North-South road
    input wire sensor_ew,     // Traffic sensor for East-West road
    output reg [2:0] ns_light, // North-South traffic light (Red=3'b100, Yellow=3'b010, Green=3'b001)
    output reg [2:0] ew_light  // East-West traffic light (Red=3'b100, Yellow=3'b010, Green=3'b001)
);

// Define states for the FSM
parameter IDLE = 3'b000,
          NS_GREEN = 3'b001,   // North-South green, East-West red
          NS_YELLOW = 3'b010,  // North-South yellow, East-West red
          EW_GREEN = 3'b011,   // North-South red, East-West green
          EW_YELLOW = 3'b100;  // North-South red, East-West yellow

// Internal signals
reg [2:0] current_state, next_state;
reg [23:0] counter;  // 24-bit counter for timing (can count up to ~16M cycles)
parameter NS_GREEN_TIME = 24'd5000000;   // Time for NS green light (adjust as needed)
parameter NS_YELLOW_TIME = 24'd1000000;  // Time for NS yellow light
parameter EW_GREEN_TIME = 24'd5000000;   // Time for EW green light
parameter EW_YELLOW_TIME = 24'd1000000;  // Time for EW yellow light

// State register
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= IDLE;
        counter <= 24'd0;
    end else begin
        current_state <= next_state;
        if (next_state != current_state) begin
            counter <= 24'd0;  // Reset counter when changing states
        end else begin
            counter <= counter + 1;  // Increment counter each cycle
        end
    end
end

// Next state logic
always @(*) begin
    case (current_state)
        IDLE: begin
            if (!reset) begin
                next_state = NS_GREEN;  // Start with North-South green
            end else begin
                next_state = IDLE;
            end
        end
        
        NS_GREEN: begin
            if (counter >= NS_GREEN_TIME - 1) begin
                next_state = NS_YELLOW;  // Move to yellow after green time
            end else begin
                next_state = NS_GREEN;
            end
        end
        
        NS_YELLOW: begin
            if (counter >= NS_YELLOW_TIME - 1) begin
                next_state = EW_GREEN;  // Move to East-West green after yellow time
            end else begin
                next_state = NS_YELLOW;
            end
        end
        
        EW_GREEN: begin
            if (counter >= EW_GREEN_TIME - 1) begin
                next_state = EW_YELLOW;  // Move to yellow after green time
            end else begin
                next_state = EW_GREEN;
            end
        end
        
        EW_YELLOW: begin
            if (counter >= EW_YELLOW_TIME - 1) begin
                next_state = NS_GREEN;  // Move back to North-South green after yellow time
            end else begin
                next_state = EW_YELLOW;
            end
        end
        
        default: next_state = IDLE;
    endcase
end

// Output logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        ns_light <= 3'b100;  // Red light initially
        ew_light <= 3'b100;  // Red light initially
    end else begin
        case (next_state)
            NS_GREEN: begin
                ns_light <= 3'b001;  // NS Green
                ew_light <= 3'b100;  // EW Red
            end
            
            NS_YELLOW: begin
                ns_light <= 3'b010;  // NS Yellow
                ew_light <= 3'b100;  // EW Red
            end
            
            EW_GREEN: begin
                ns_light <= 3'b100;  // NS Red
                ew_light <= 3'b001;  // EW Green
            end
            
            EW_YELLOW: begin
                ns_light <= 3'b100;  // NS Red
                ew_light <= 3'b010;  // EW Yellow
            end
            
            default: begin
                ns_light <= 3'b100;  // NS Red (default)
                ew_light <= 3'b100;  // EW Red (default)
            end
        endcase
    end
end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_controller;
    reg clk;
    reg reset;
    reg sensor_ns;
    reg sensor_ew;
    wire [2:0] ns_light;
    wire [2:0] ew_light;
    
    // Instantiate the traffic light controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .sensor_ns(sensor_ns),
        .sensor_ew(sensor_ew),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period
    end
    
    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        sensor_ns = 0;
        sensor_ew = 0;
        
        #10;
        reset = 0;  // Start the controller
        
        // Run for some time to observe the state transitions
        #100000000;  // Run for a long time to see multiple cycles
        
        $finish;
    end
    
    // Monitor the outputs
    initial begin
        $monitor("Time: %0t | NS Light: %b | EW Light: %b | State: %s", 
                 $time, ns_light, ew_light, 
                 (uut.current_state == uut.IDLE) ? "IDLE" :
                 (uut.current_state == uut.NS_GREEN) ? "NS_GREEN" :
                 (uut.current_state == uut.NS_YELLOW) ? "NS_YELLOW" :
                 (uut.current_state == uut.EW_GREEN) ? "EW_GREEN" :
                 (uut.current_state == uut.EW_YELLOW) ? "EW_YELLOW" : "UNKNOWN");
    end
endmodule