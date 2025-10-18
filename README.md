# Traffic Light Controller Design

This project implements a traffic light controller using a finite state machine (FSM) in Verilog. The controller manages traffic lights for two directions (North-South and East-West) with appropriate timing for each light state.

## Files Included

1. `traffic_light_fsm.v` - Main traffic light controller module
2. `traffic_light_tb.v` - Testbench for the controller
3. `README.md` - This documentation file

## Design Overview

The traffic light controller cycles through the following states:

- **RED_NS**: North-South red light (30 seconds), East-West green light
- **RED_YELLOW_NS**: North-South red+yellow lights (5 seconds), East-West green light
- **GREEN_NS**: North-South green light (25 seconds), East-West red light
- **YELLOW_NS**: North-South yellow light (5 seconds), East-West red light
- **RED_EW**: East-West red light (30 seconds), North-South green light
- **RED_YELLOW_EW**: East-West red+yellow lights (5 seconds), North-South green light
- **GREEN_EW**: East-West green light (25 seconds), North-South red light
- **YELLOW_EW**: East-West yellow light (5 seconds), North-South red light

## Module Interface

```
module traffic_light_controller (
    input clk,           // Clock input (assumes 50MHz)
    input reset,         // Reset signal
    output [2:0] ns_light,  // North-South light: [2]Red, [1]Yellow, [0]Green
    output [2:0] ew_light   // East-West light: [2]Red, [1]Yellow, [0]Green
);
```

## Timing

The controller assumes a 50MHz clock and implements the following timing:

- Red light (NS or EW): 30 seconds
- Red+Yellow transition: 5 seconds
- Green light (NS or EW): 25 seconds
- Yellow light (NS or EW): 5 seconds

This results in a complete cycle of 130 seconds (about 2 minutes and 10 seconds).

## State Machine Operation

The FSM uses a clock divider to generate 1-second intervals for timing. Each state has an associated time duration that is counted using a counter. When the counter reaches the maximum for the current state, the FSM transitions to the next state.

## How to Simulate

To simulate this design, you would typically use a Verilog simulator like Icarus Verilog:

```bash
iverilog -o traffic_light_sim traffic_light_fsm.v traffic_light_tb.v
vvp traffic_light_sim
```

This would run the testbench and show the state transitions over time.

## Output Encoding

- ns_light[2]: North-South Red
- ns_light[1]: North-South Yellow
- ns_light[0]: North-South Green
- ew_light[2]: East-West Red
- ew_light[1]: East-West Yellow
- ew_light[0]: East-West Green

## Safety Features

The design includes a safe default state where both directions show red lights in case of an unexpected state transition.