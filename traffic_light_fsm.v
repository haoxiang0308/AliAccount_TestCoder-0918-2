// Traffic Light Controller using Finite State Machine
// Controls a simple traffic light system with pedestrian crossing
// States: Red, Red+Yellow, Green, Yellow

module traffic_light_fsm (
    input wire clk,
    input wire reset,
    input wire pedestrian_request,  // Pedestrian button press
    output reg [2:0] traffic_light, // R=3'b100, Y=3'b010, G=3'b001
    output reg [2:0] pedestrian_light // R=3'b100, NA=3'b010, G=3'b001
);

    // Define states
    parameter RED_STATE = 3'b000;
    parameter RED_YELLOW_STATE = 3'b001;
    parameter GREEN_STATE = 3'b010;
    parameter YELLOW_STATE = 3'b011;
    parameter PED_GREEN_STATE = 3'b100;  // Pedestrian crossing time
    
    // Timer parameters (assuming 1Hz clock for demo, adjust as needed)
    parameter RED_TIME = 20;      // 20 seconds in red
    parameter RED_YELLOW_TIME = 3; // 3 seconds in red-yellow
    parameter GREEN_TIME = 15;    // 15 seconds in green
    parameter YELLOW_TIME = 5;    // 5 seconds in yellow
    parameter PED_TIME = 10;      // 10 seconds for pedestrian crossing
    
    // Internal signals
    reg [2:0] current_state, next_state;
    reg [5:0] counter;  // Counter for timing (up to 63 seconds)
    reg counter_enable;
    
    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED_STATE;
            counter <= 0;
        end else begin
            if (counter_enable) begin
                if (counter < 63) begin
                    counter <= counter + 1;
                end else begin
                    counter <= 0;  // Reset counter when it overflows
                end
            end else begin
                counter <= 0;
            end
            
            current_state <= next_state;
        end
    end
    
    // Next state logic
    always @(*) begin
        case (current_state)
            RED_STATE: begin
                if (counter >= RED_TIME || pedestrian_request) begin
                    next_state = RED_YELLOW_STATE;
                end else begin
                    next_state = RED_STATE;
                end
            end
            
            RED_YELLOW_STATE: begin
                if (counter >= RED_YELLOW_TIME) begin
                    next_state = GREEN_STATE;
                end else begin
                    next_state = RED_YELLOW_STATE;
                end
            end
            
            GREEN_STATE: begin
                if (counter >= GREEN_TIME) begin
                    next_state = YELLOW_STATE;
                end else begin
                    next_state = GREEN_STATE;
                end
            end
            
            YELLOW_STATE: begin
                if (counter >= YELLOW_TIME) begin
                    next_state = PED_GREEN_STATE;
                end else begin
                    next_state = YELLOW_STATE;
                end
            end
            
            PED_GREEN_STATE: begin
                if (counter >= PED_TIME) begin
                    next_state = RED_STATE;
                end else begin
                    next_state = PED_GREEN_STATE;
                end
            end
            
            default: next_state = RED_STATE;
        endcase
    end
    
    // Counter enable logic
    always @(*) begin
        case (current_state)
            RED_STATE: counter_enable = 1;
            RED_YELLOW_STATE: counter_enable = 1;
            GREEN_STATE: counter_enable = 1;
            YELLOW_STATE: counter_enable = 1;
            PED_GREEN_STATE: counter_enable = 1;
            default: counter_enable = 0;
        endcase
    end
    
    // Output logic - traffic lights and pedestrian lights
    always @(*) begin
        case (current_state)
            RED_STATE: begin
                traffic_light = 3'b100;       // Red
                pedestrian_light = 3'b001;    // Pedestrian Green (walk)
            end
            
            RED_YELLOW_STATE: begin
                traffic_light = 3'b110;       // Red + Yellow
                pedestrian_light = 3'b100;    // Pedestrian Red (don't walk)
            end
            
            GREEN_STATE: begin
                traffic_light = 3'b001;       // Green
                pedestrian_light = 3'b100;    // Pedestrian Red (don't walk)
            end
            
            YELLOW_STATE: begin
                traffic_light = 3'b010;       // Yellow
                pedestrian_light = 3'b100;    // Pedestrian Red (don't walk)
            end
            
            PED_GREEN_STATE: begin
                traffic_light = 3'b100;       // Red
                pedestrian_light = 3'b001;    // Pedestrian Green (walk)
            end
            
            default: begin
                traffic_light = 3'b100;       // Red (safe state)
                pedestrian_light = 3'b100;    // Pedestrian Red (safe state)
            end
        endcase
    end
    
endmodule

// Testbench for traffic light controller
module traffic_light_tb;
    reg clk;
    reg reset;
    reg pedestrian_request;
    wire [2:0] traffic_light;
    wire [2:0] pedestrian_light;
    
    // Instantiate the traffic light FSM
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .pedestrian_request(pedestrian_request),
        .traffic_light(traffic_light),
        .pedestrian_light(pedestrian_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #500 clk = ~clk;  // 1KHz clock for faster simulation (each second = 0.5s sim time)
    end
    
    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        pedestrian_request = 0;
        #1000;
        reset = 0;
        
        // Wait in red state
        #50000;  // 25 real seconds
        
        // Request pedestrian crossing
        pedestrian_request = 1;
        #1000;   // 0.5 real seconds
        pedestrian_request = 0;
        
        // Continue simulation
        #100000; // 50 more real seconds
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | Traffic Light: %b | Ped Light: %b | State: %s | Counter: %d", 
                 $time, traffic_light, pedestrian_light, 
                 (uut.current_state == uut.RED_STATE) ? "RED" :
                 (uut.current_state == uut.RED_YELLOW_STATE) ? "RED_YELLOW" :
                 (uut.current_state == uut.GREEN_STATE) ? "GREEN" :
                 (uut.current_state == uut.YELLOW_STATE) ? "YELLOW" :
                 (uut.current_state == uut.PED_GREEN_STATE) ? "PED_GREEN" : "UNKNOWN",
                 uut.counter);
    end
    
endmodule