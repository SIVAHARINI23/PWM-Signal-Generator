
# PWM Signal Generator using Verilog HDL

## Project Overview
Designed and implemented a Pulse Width Modulation (PWM) signal generator using Verilog HDL with adjustable duty cycle.

## Objectives
- Generate PWM signals using digital logic.
- Control output duty cycle.
- Understand counter and comparator-based design.
- Verify functionality through simulation.

## Features
- Adjustable duty cycle (25%, 50%, 75%).
- Counter-based PWM generation.
- Comparator-based output control.
- Reset functionality.
- Parameterized PWM period.

## Design Description
The design uses a counter to generate a periodic signal.
A comparator controls the PWM output based on the
selected duty cycle.

## Technologies Used
- Verilog HDL
- Xilinx Vivado 2024.2
- RTL Design
- FPGA Design

## Project Structure
- rtl/pwm_generator.v
- testbench/pwm_generator_tb.v

## Simulation
The testbench applies different duty-cycle values
and observes the PWM output.

## Author
Sivaharini K
