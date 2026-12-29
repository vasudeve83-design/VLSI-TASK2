# VLSI Design Internship — Task 02: Write Verilog

## Project
**Reset-Controlled Enabled AND Digital Controller**

This project implements the small synthesizable logic module requested in the Swynex Technologies VLSI Design Internship Task 02 brief. The supplied practice records are fictional/synthetic.

## Logic specification
Inputs: `reset`, `enable`, `input_a`, `input_b` (1-bit each). Output: `output_y` (1-bit).

The supplied truth table supports the following behavior:

- `reset` is active-high and has priority: when `reset=1`, output is `0`.
- When `reset=0`, output is high only if `enable=1`, `input_a=1`, and `input_b=1`.
- Otherwise output is `0`.

Boolean equation:

```text
output_y = (~reset) & enable & input_a & input_b
```

## Files and folders
- `rtl/digital_controller.v` — synthesizable Verilog source.
- `testbench/tb_digital_controller.v` — testbench for a Verilog simulator; includes normal, unknown/missing input, and non-binary reset cases.
- `data/practice-data-original.csv` — unchanged supplied input.
- `data/data-dictionary-original.csv` — unchanged supplied field dictionary.
- `data/practice-data-validated.csv` — working output with observed output and validation status appended.
- `validation/validation-template-original.csv` — unchanged supplied validation template.
- `validation/validation-results.csv` — completed validation table, including all 16 supplied records and 3 additional scenarios.
- `evidence/validation-run.txt` — reference-model validation log and execution limitation.

## Tools
- Verilog HDL (combinational RTL).
- Python 3 / pandas for CSV inspection and independent truth-table reference checks.
- Icarus Verilog (recommended) or another Verilog simulator to execute the HDL testbench.

## Reproduce the HDL simulation
Install Icarus Verilog, then from this project directory run:

```bash
iverilog -g2012 -o sim.out rtl/digital_controller.v testbench/tb_digital_controller.v
vvp sim.out
```

Expected simulator output includes PASS for the normal case, missing/unknown input case, non-binary reset case, and `SUMMARY: ALL TESTS PASSED`.

## Validation performed and evidence status
All 16 supplied binary records were checked against the Boolean equation. Three additional scenarios were evaluated:
1. Normal enabled all-ones input: expected `1`, observed `1`.
2. Missing/unknown `input_b`: expected `x`, observed `x` in four-state reference semantics.
3. Constraint violation (unknown `reset`, although reset is constrained to binary 0/1): expected `x`, observed `x` in four-state reference semantics.

**Important honesty note:** A Verilog simulator was not installed in the environment used to prepare this package. The recorded observed values are from an independent four-state reference evaluator, not from an executed HDL simulator. The included testbench is ready to run; execute the commands above to generate simulator evidence before claiming HDL simulation has passed.

## Assumptions
- All normal operating inputs are single-bit binary values (`0` or `1`).
- Reset is active-high and synchronous/asynchronous timing is not modeled because this is a combinational logic assignment; it acts as a combinational output override.
- Unknown (`x`) values are used only in simulation edge cases to demonstrate four-state propagation, not as valid hardware input values.
- The expected outputs in the supplied CSV are treated as the authoritative specification.

## Limitations
- This is a small combinational logic block, not a complete sequential controller.
- No clock, state machine, timing constraints, FPGA pin mapping, or physical implementation is specified.
- No synthesis, timing analysis, or HDL simulator execution was available during package creation.

## Original-to-output workflow
1. Read the supplied practice data and data dictionary without changing the originals.
2. Infer the truth-table behavior from all 16 supplied rows.
3. Implement the Boolean equation in synthesizable Verilog.
4. Create a working CSV with observed outputs and pass/fail status.
5. Populate validation results and provide a simulator testbench for reproduction.
