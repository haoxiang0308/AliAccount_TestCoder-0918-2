# Traffic Light FSM

This repository contains a Verilog implementation of a traffic light controller using a finite state machine (FSM).

## Files

- `traffic_light_fsm.v`: Main traffic light controller module
- `traffic_light_tb.v`: Testbench for the traffic light controller

## Design Overview

The traffic light controller implements a 4-state finite state machine:

1. **RED_STATE**: Main road red light, cross road green light
2. **GREEN_STATE**: Main road green light, cross road red light
3. **YELLOW_STATE**: Main road yellow light, cross road red light
4. **RED_STAGGER_STATE**: Main road red light, cross road yellow light (allows cross road traffic to clear)

## Features

- Dual traffic light control (main road and cross road)
- Configurable timing for each light state
- Synchronous reset functionality
- Safety defaults in case of unexpected states

## State Timing

- Red light time: 5,000,000 clock cycles
- Green light time: 3,000,000 clock cycles
- Yellow light time: 1,000,000 clock cycles
- Stagger time: 500,000 clock cycles

## Light Encoding

Each light output is encoded as a 3-bit vector [R, Y, G]:
- Bit 2: Red light
- Bit 1: Yellow light
- Bit 0: Green light

## Operation

The FSM cycles through states based on timer values, ensuring safe transitions between traffic light phases. The controller prioritizes safety by defaulting to red lights in case of unexpected states.