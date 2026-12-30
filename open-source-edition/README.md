# Digital Design with Verilog, Part I: Open-Source Edition

**A Hands-On Laboratory Guide with Icarus Verilog, GTKWave and Yosys**
Edgar René Ramos Acosta

This folder has the code of the open-source edition of the book: 16 labs with their Verilog RTL and self-checking testbenches, 34 practice exercises, and the logs of the reference run. It is a separate edition from the Active-HDL/Quartus one, although both use the same Verilog sources.

## What you need

- [OSS CAD Suite](https://github.com/YosysHQ/oss-cad-suite-build), which already includes Icarus Verilog, GTKWave and Yosys. The reference run used the Windows bundle 20261229.
- Python 3, only for the two runner scripts.

Activate the tools first. On Windows, run `start.bat` from the OSS CAD Suite folder; in PowerShell, use its `environment.ps1`. On Linux or macOS, run `source <folder>/environment`.

## Run one lab by hand

```
cd labs/01a_gate_and
iverilog -g2005 -DVCD -s tb_gate_and -o sim.vvp -f files.f
vvp sim.vvp
gtkwave wave.vcd
yosys -l synthesis.log -s synth.ys
```

You should see `PASS tb_gate_and checks=4`. If there is no PASS line, do not accept the lab just because the simulator exited.

Each lab folder is independent. `files.f` lists the simulation files in compile order, and `synth.ys` uses the RTL only, never the testbench.

## Run all the labs

From this folder:

```
python scripts/run_labs.py
python scripts/run_yosys.py
python scripts/run_labs.py --lab 2
python scripts/run_labs.py --negative-control
```

Use `--lab 1a` to `1h` for a single gate exercise, and `--lab 1` for the entire gate section. The negative control changes XOR to OR in a copy of the half adder, and it passes only if the testbench detects the fault. All output goes to a new `build/` folder, so the original sources are not touched.

## Labs

| Lab | Folder | Checks |
|---|---|---:|
| 01A AND | `labs/01a_gate_and` | 4 |
| 01B OR | `labs/01b_gate_or` | 4 |
| 01C NOT | `labs/01c_gate_not` | 2 |
| 01D NAND | `labs/01d_gate_nand` | 4 |
| 01E NOR | `labs/01e_gate_nor` | 4 |
| 01F XOR | `labs/01f_gate_xor` | 4 |
| 01G XNOR | `labs/01g_gate_xnor` | 4 |
| 01H Seven gates integrated | `labs/01_logic_gates` | 4 |
| 02 Half adder | `labs/02_half_adder` | 4 |
| 03 Full adder | `labs/03_full_adder` | 8 |
| 04 Four-bit ripple adder | `labs/04_ripple_adder4` | 512 |
| 05 D flip-flop with enable | `labs/05_dff_enable` | 7 |
| 06 Four-bit counter | `labs/06_counter4` | 21 |
| 07 Decade counter | `labs/07_decade_counter` | 24 |
| 08 Accumulator | `labs/08_accumulator4` | 777 |
| 09 Parameterized add/subtract | `labs/09_add_sub_n` | 512 |
| **Total** | | **1,895** |

The exercises, the answer key and an evidence worksheet are in `practices/`.

## Verification

On December 29, 2026, the 16 labs passed their 1,895 checks with Icarus Verilog 14.0 (development build), and the 16 designs passed the generic synthesis of Yosys 0.72+148 with `check -assert`. The logs, waveforms and netlists are in `evidence/windows_reference/`. In those logs, the personal folder of the installation path was removed; nothing else was changed.

This is evidence of simulation and generic synthesis. There was no FPGA implementation, timing closure or hardware test.

## Rights

The code and the exercises are original content of the author. Being public does not mean that they have an open-source license. The tools have their own licenses: GPL terms for Icarus Verilog and GTKWave, and ISC for Yosys. The book manuscript and the cover are not included here.
