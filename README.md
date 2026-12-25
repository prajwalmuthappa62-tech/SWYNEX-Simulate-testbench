# SWYNEX VLSI Design Internship - Task 03: Simulate Testbench

## Overview
This repository contains my work for Task 03 of the SWYNEX VLSI Design Internship. Building on the synthesizable RTL module from Task 02 (`digital_controller.v`), I wrote a self-checking Verilog testbench (`tb_digital_controller.v`) to simulate all 16 truth-table states from `practice-data.csv` plus a synthetic missing-input edge case.

## Tools & Workflow
* **Simulator:** Icarus Verilog (via EDA Playground)
* **Waveform Viewer:** EPWave / VCD (`waveform.png`)
* **Steps:**
  1. Copied `digital_controller.v` (DUT) from Task 02 into this repository.
  2. Wrote `tb_digital_controller.v` with a 10 ns clock (`always #5 clk = ~clk`), an `apply_test` task that checks registered outputs 1 ns after `posedge clk`, and VCD dumping.
  3. Simulated all 16 cases (`T01`–`T16`) and a synthetic unknown-input case (`input_a = 1'bx`).
  4. Logged expected vs. observed results in `validation-results.csv` and saved the console output in `simulation-log.txt` and waveform in `waveform.png`.

## Results Summary
* **Exhaustive Truth Table (`T01`–`T16`):** 16 PASSED, 0 FAILED (`pass_count = 16`, `fail_count = 0`).
* **Active High Output (`T08`):** `out = 1` confirmed only when `reset=0, enable=1, input_a=1, input_b=1`.
* **Reset Override (`T16`):** `out = 0` confirmed when `reset=1` even with `enable=1, input_a=1, input_b=1`.
* **Missing-Input Case (`EDGE_MISSING`):** `input_a = 1'bx` propagated `x` to `out` rather than silently defaulting to `0`.

## Waveform Evidence
![Simulation Waveform](waveform.png)

## Assumptions & Limitations
* **Clocking:** A 10 ns clock period is used for functional simulation since `practice-data.csv` does not specify a clock frequency.
* **Timing:** Gate-level delays, setup/hold violations, and post-synthesis timing are not modeled here.
* **Data Source:** All 16 input combinations and the missing-input test case are synthetic practice data.

## Files Included
* `digital_controller.v` — Synthesizable RTL module (DUT) from Task 02.
* `tb_digital_controller.v` — Self-checking Verilog testbench with VCD dump.
* `simulation-log.txt` — Console output log showing 16/16 passes and the edge-case check.
* `waveform.png` — EPWave simulation waveform screenshot.
* `practice-data.csv` — Original 16-row synthetic input dataset.
* `data-dictionary.csv` — Field definitions for the dataset.
* `validation-template.csv` — Original validation template provided for the task.
* `validation-results.csv` — Completed validation log with simulation evidence.