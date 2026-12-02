# Washing Machine Controller using Verilog HDL

A digital washing machine controller designed using **Verilog HDL** and a **Finite State Machine (FSM)** architecture. The design was developed and functionally simulated using Xilinx Vivado.

## Project Overview

This project implements a simplified automatic washing machine controller that manages different stages of a washing cycle through a seven-state FSM.

The controller manages water filling, washing, rinsing, draining, and spinning operations.

## FSM Architecture

The controller consists of seven states:

1. IDLE – Waits for the start signal.
2. FILL – Fills the water tank.
3. WASH – Performs the washing operation.
4. RINSE – Performs the rinsing operation.
5. DRAIN – Drains the water.
6. SPIN – Spins clothes for drying.
7. COMPLETE – Indicates completion of the washing cycle.

## Features

- Seven-state Finite State Machine.
- Water-level monitoring and control.
- Washing, rinsing and spinning operations.
- Counter-based timing control.
- Spin-speed control.
- Asynchronous reset.
- Behavioral simulation using a Verilog testbench.

## Tools & Technologies

- Verilog HDL
- Xilinx Vivado
- Behavioral Simulation
- Finite State Machine Design

## Project Structure

```text
verilog-washing-machine-controller/
├── rtl/
│   └── washing_machine.v
├── testbench/
│   └── washing_machine_tb.v
├── simulation/
│   └── waveform.png
├── docs/
│   └── fsm_state_diagram.png
└── README.md
```

## Simulation Results

The design was tested using a dedicated Verilog testbench in Xilinx Vivado.

The behavioral simulation demonstrated:
- Water filling and draining.
- Washing and rinsing activation.
- Spin-speed changes.
- Completion signal activation.

![Simulation Waveform](simulation/waveform.png)

## FSM State Diagram

![FSM State Diagram](docs/fsm_state_diagram.png)

## Project Scope

This project focuses on RTL design and functional verification through behavioral simulation. Physical FPGA implementation and hardware testing were not performed.

## Learning Outcomes

- Understanding FSM-based digital system design.
- Writing synthesizable Verilog RTL.
- Implementing sequential logic and counters.
- Developing testbenches.
- Analyzing simulation waveforms using Vivado.

---

**Author:** Prabil Timalsena

**Field:** Electronics and Information Engineering

**Project Type:** Digital Design / Verilog HDL
