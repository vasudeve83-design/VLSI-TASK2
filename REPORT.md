# Task 02 — Implementation Report

## Objective
Implement a small synthesizable logic module in Verilog using the supplied synthetic practice data.

## Design
The 16 supplied rows show that output is asserted only for `reset=0`, `enable=1`, `input_a=1`, and `input_b=1`. The Verilog module implements `output_y = (~reset) & enable & input_a & input_b`.

## Results
The independent reference evaluation checked all 16 supplied cases. Three additional scenarios cover a normal input, an unknown/missing input, and a documented binary-input constraint violation. Detailed expected/observed values are in `validation/validation-results.csv`.

## Evidence qualification
The Python reference evaluator produced the recorded observations. A Verilog simulator was not available, so HDL simulation is not represented as completed. Run the included testbench with Icarus Verilog using the README commands to obtain simulator output.

## Reproducibility
See `README.md` for file descriptions, assumptions, limitations, and commands.
