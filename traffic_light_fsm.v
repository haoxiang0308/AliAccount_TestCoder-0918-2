// Traffic Light Controller using Finite State Machine
// States: Red (30s), Red+Yellow (5s), Green (25s), Yellow (5s)
// Outputs: Red, Yellow, Green for both North-South and East-West directions

module traffic_light_controller (
    input clk,
    input reset,
    output reg [2:0] ns_light,  // North-South: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] ew_light   // East-West: [2]Red, [1]Yellow, [0]Green
);

// State encoding
parameter RED_NS = 3'b001,
          RED_YELLOW_NS = 3'b010,
          GREEN_NS = 3'b100,
          YELLOW_NS = 3'b101,
          RED_EW = 3'b110,
          RED_YELLOW_EW = 3'b111,
          GREEN_EW = 3'b000,
          YELLOW_EW = 3'b011;

// Internal signals
reg [2:0] current_state, next_state;
reg [31:0] counter;
reg [31:0] counter_max;

// Clock divider for 1 second delay (assuming 50MHz clock)
parameter CLK_DIV = 50000000; // Adjust for 1 sec if using 50MHz clock
reg [31:0] clk_divider;

// State register
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= RED_NS;
        clk_divider <= 0;
        counter <= 0;
    end else begin
        clk_divider <= clk_divider + 1;
        
        if (clk_divider == CLK_DIV - 1) begin
            clk_divider <= 0;
            if (counter < counter_max) begin
                counter <= counter + 1;
            end else begin
                counter <= 0;
                current_state <= next_state;
            end
        end
    end
end

// Next state logic
always @(*) begin
    case (current_state)
        RED_NS: begin
            next_state = RED_YELLOW_NS;
            counter_max = 30;  // 30 seconds red
        end
        RED_YELLOW_NS: begin
            next_state = GREEN_NS;
            counter_max = 5;   // 5 seconds red+yellow
        end
        GREEN_NS: begin
            next_state = YELLOW_NS;
            counter_max = 25;  // 25 seconds green
        end
        YELLOW_NS: begin
            next_state = RED_EW;
            counter_max = 5;   // 5 seconds yellow
        end
        RED_EW: begin
            next_state = RED_YELLOW_EW;
            counter_max = 30;  // 30 seconds red
        end
        RED_YELLOW_EW: begin
            next_state = GREEN_EW;
            counter_max = 5;   // 5 seconds red+yellow
        end
        GREEN_EW: begin
            next_state = YELLOW_EW;
            counter_max = 25;  // 25 seconds green
        end
        YELLOW_EW: begin
            next_state = RED_NS;
            counter_max = 5;   // 5 seconds yellow
        end
        default: begin
            next_state = RED_NS;
            counter_max = 30;
        end
    endcase
end

// Output logic
always @(*) begin
    case (current_state)
        RED_NS: begin
            ns_light = 3'b100;  // Red on
            ew_light = 3'b001;  // Green on
        end
        RED_YELLOW_NS: begin
            ns_light = 3'b110;  // Red and Yellow on
            ew_light = 3'b001;  // Green on
        end
        GREEN_NS: begin
            ns_light = 3'b001;  // Green on
            ew_light = 3'b100;  // Red on
        end
        YELLOW_NS: begin
            ns_light = 3'b010;  // Yellow on
            ew_light = 3'b100;  // Red on
        end
        RED_EW: begin
            ns_light = 3'b001;  // Green on
            ew_light = 3'b100;  // Red on
        end
        RED_YELLOW_EW: begin
            ns_light = 3'b001;  // Green on
            ew_light = 3'b110;  // Red and Yellow on
        end
        GREEN_EW: begin
            ns_light = 3'b100;  // Red on
            ew_light = 3'b001;  // Green on
        end
        YELLOW_EW: begin
            ns_light = 3'b100;  // Red on
            ew_light = 3'b010;  // Yellow on
        end
        default: begin
            ns_light = 3'b100;  // Red on
            ew_light = 3'b100;  // Red on (safe state)
        end
    endcase
end

endmodule