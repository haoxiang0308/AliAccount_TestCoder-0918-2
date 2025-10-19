// Traffic Light Controller using Finite State Machine
// Controls a basic traffic light system with pedestrian crossing
module traffic_light_controller (
    input clk,
    input reset,
    input pedestrian_request,  // Pedestrian button press
    output reg [2:0] ns_light, // North-South light: 3'b001=Green, 3'b010=Yellow, 3'b100=Red
    output reg [2:0] ew_light  // East-West light: 3'b001=Green, 3'b010=Yellow, 3'b100=Red
);

// Define states for the traffic light FSM
parameter IDLE = 3'b000;
parameter NS_GREEN = 3'b001;
parameter NS_YELLOW = 3'b010;
parameter EW_GREEN = 3'b011;
parameter EW_YELLOW = 3'b100;
parameter PED_WAIT = 3'b101;  // Wait for pedestrian crossing to finish

// Internal state register
reg [2:0] current_state, next_state;

// Timer for state duration
reg [15:0] timer;
reg [15:0] timer_limit;
reg timer_done;

// Counter for clock division to create slower timing
reg [23:0] clock_counter;
parameter CLOCK_DIV = 25000000; // Assuming 25MHz clock for 1 second intervals

// Clock divider
always @(posedge clk) begin
    if (reset) begin
        clock_counter <= 0;
    end else begin
        if (clock_counter >= CLOCK_DIV - 1) begin
            clock_counter <= 0;
        end else begin
            clock_counter <= clock_counter + 1;
        end
    end
end

// Timer control
assign timer_done = (timer >= timer_limit);

always @(posedge clk or posedge reset) begin
    if (reset) begin
        timer <= 0;
    end else if (current_state != next_state) begin
        timer <= 0;
    end else if (clock_counter == 0 && !timer_done) begin
        timer <= timer + 1;
    end
end

// State transition logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= NS_GREEN;
    end else begin
        current_state <= next_state;
    end
end

// Next state logic
always @(*) begin
    case (current_state)
        NS_GREEN: 
            if (pedestrian_request || timer_done)
                next_state = NS_YELLOW;
            else
                next_state = NS_GREEN;
                
        NS_YELLOW:
            if (timer_done)
                next_state = EW_GREEN;
            else
                next_state = NS_YELLOW;
                
        EW_GREEN:
            if (pedestrian_request || timer_done)
                next_state = EW_YELLOW;
            else
                next_state = EW_GREEN;
                
        EW_YELLOW:
            if (timer_done)
                next_state = NS_GREEN;
            else
                next_state = EW_YELLOW;
                
        default:
            next_state = NS_GREEN;
    endcase
end

// Output logic - set timer limits and light outputs
always @(posedge clk or posedge reset) begin
    if (reset) begin
        ns_light <= 3'b100; // Red
        ew_light <= 3'b001; // Green
        timer_limit <= 16'd50; // Start with 50 cycles (50 seconds with 1 sec clock)
    end else begin
        case (current_state)
            NS_GREEN: begin
                ns_light <= 3'b001; // Green
                ew_light <= 3'b100; // Red
                timer_limit <= 16'd50; // Green for 50 seconds
            end
            NS_YELLOW: begin
                ns_light <= 3'b010; // Yellow
                ew_light <= 3'b100; // Red
                timer_limit <= 16'd5; // Yellow for 5 seconds
            end
            EW_GREEN: begin
                ns_light <= 3'b100; // Red
                ew_light <= 3'b001; // Green
                timer_limit <= 16'd50; // Green for 50 seconds
            end
            EW_YELLOW: begin
                ns_light <= 3'b100; // Red
                ew_light <= 3'b010; // Yellow
                timer_limit <= 16'd5; // Yellow for 5 seconds
            end
            default: begin
                ns_light <= 3'b100; // Red
                ew_light <= 3'b001; // Green
                timer_limit <= 16'd50;
            end
        endcase
    end
end

endmodule