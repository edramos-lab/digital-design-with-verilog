# Digital Design with Verilog
**A Hands-On Laboratory Guide to RTL, Testbenches, and FPGA Simulation**  
Edgar René Ramos Acosta

This repository has the lab code of the two editions of the book. Both use the same Verilog sources and testbenches, so choose the one that matches your tools:

| Edition | Tools | Where |
|---|---|---|
| **Open-source edition** | Icarus Verilog, GTKWave, Yosys | [open-source-edition/](open-source-edition/README.md) |
| **Active-HDL edition** | Active-HDL, Questa, Quartus (Icarus optional) | [Verilog_Labs.zip](Verilog_Labs.zip), described below |

To get everything at once, use **Code > Download ZIP** on this page.

## Active-HDL edition

[Download the complete lab source project](Verilog_Labs.zip). The archive contains all 16 independent reference projects with Verilog RTL, self-checking testbenches, file manifests, Questa macros, Icarus runner, CI workflow, 34 practice activities and reproducible evidence. Extract it to a new directory to use the source tree.

| Section | Exercises | Active-HDL checks |
|---|---:|---:|
| 01A–01G — AND, OR, NOT, NAND, NOR, XOR, XNOR | 7 | 26 |
| 01H — All seven gates integrated | 1 | 4 |
| 02–04 — Half adder, full adder, four-bit ripple adder | 3 | 524 |
| 05–08 — D flip-flop, binary counter, decade counter, accumulator | 4 | 829 |
| 09 — Parameterized add/subtract | 1 | 512 |
| **Total** | **16** | **1,895** |

### Run the labs

- **Active-HDL:** follow the [verified GUI workflow](Active_HDL_Workflow.md), using **one shared workspace and design for all 16 labs**, with independent source files and testbench tops. Create the workspace once; finish the current simulation before changing the top, and save a separate waveform, database, and transcript for each lab. The archive supplies source and evidence, not a preconfigured `.aws` workspace.
- **Icarus Verilog:** install Icarus and Python 3, extract the archive, then run `python scripts/run_labs.py` from its root.
- **Questa:** choose the lab folder, then run `do questa.do` in the simulator transcript. These macros are provided but were not executed in the latest validation.
- **Quartus:** synthesize the RTL top only, not its testbench; use a verified FPGA part and board constraints.

### Verification

All 16 reference benches passed **1,895 checks** in Icarus Verilog 11.0 and in Active-HDL Student Edition 17.0. See the [Active-HDL verification table](Active_HDL_Verification.md). This is RTL simulation evidence, not hardware or timing qualification. Active-HDL is an Aldec product; its software license terms apply.

## Rights

The book manuscript, cover, private course recordings, proprietary software and interface screenshots are not included. Public visibility does not imply an open-source license.
