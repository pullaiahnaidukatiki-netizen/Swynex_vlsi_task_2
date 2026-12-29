# Swynex Technologies VLSI Internship — Task 02: Behavioral Verilog & Verification

This repository contains my work for Task 02 of the Swynex Technologies VLSI Design Internship: writing a behavioral Verilog model for `digital_controller`, verifying it in Xilinx Vivado against the provided test vectors, and documenting the RTL structure and waveform results.

## What the Design Does

`digital_controller` is a combinational control block with four inputs (`reset`, `enable`, `input_a`, `input_b`) and one output (`out`):

- When `reset` is high (`1`), `out` is forced low (`0`), overriding the data path.
- When `reset` is low (`0`), `out` evaluates `enable & input_a & input_b`.
- Because there is no clock or sequential state element in this behavioral description, `reset` acts as a combinational override rather than a clocked synchronous/asynchronous register reset.

## Repository Contents

- RTL source: `controller_behaviroal.v`
- Testbench: `controller_tb.v`
- Input vectors: `practice-data.csv` (kept untouched from the original task files)
- Data dictionary: `data-dictionary.csv`
- Completed validation sheet: `validation-template.csv`
- Verification evidence: `RTL_schematic.png` and `output_waveforms.png`

## Simulation & Verification (Vivado)

I ran behavioral simulation in Vivado (`xsim`) with `controller_tb` as the top simulation module:

- Checked all 16 vectors from `practice-data.csv` (`T001`–`T016`).
- Added an unknown-propagation check (`X` on `input_b` while enabled and out of reset) and a reset-override check with active inputs.
- Result: **0 mismatches** (`SUMMARY | mismatches=0`).

### Notes from Debugging

- While setting up the project, I hit elaboration errors caused by a module-name mismatch in the testbench instantiation (including the `controller_behaviroal` spelling in the file name) and had to switch scope from Vivado's internal `glbl` signals (`JTAG_USER_TDO*`, `GRES_*`) to `controller_tb` / `dut` to view the actual waveforms.
- For clean synthesis/elaboration in Vivado, keep `=== 1'bx` / `1'bx` checks inside the testbench rather than driving `X` inside the RTL module itself.

## How to Reproduce

1. Create a Vivado project (e.g., `project_3`) and add `controller_behaviroal.v` as a Design Source and `controller_tb.v` as a Simulation Source.
2. Set `controller_tb` as the simulation top module.
3. Run **Behavioral Simulation**, add `reset`, `enable`, `input_a`, `input_b`, and `out` to the Waveform window, and click **Run All** / **Zoom Fit**.
4. Check the Tcl Console for `T001`–`T016` and `SUMMARY | mismatches=0`.
