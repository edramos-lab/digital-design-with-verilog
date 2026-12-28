# Active-HDL verification results

Date: 2026-12-27 (Pacific time). Tool: Aldec Active-HDL Student Edition 17.0, Windows, Verilog-2005 for the isolated libraries. All 32 unique module listings from the book match the companion source after removing presentation whitespace; 16 reference testbenches executed. No substantive source differences were found.

| Lab | Testbench | Expected and observed checks | Result |
|---|---|---:|---|
| 01A | tb_gate_and | 4 | PASS |
| 01B | tb_gate_or | 4 | PASS |
| 01C | tb_gate_not | 2 | PASS |
| 01D | tb_gate_nand | 4 | PASS |
| 01E | tb_gate_nor | 4 | PASS |
| 01F | tb_gate_xor | 4 | PASS |
| 01G | tb_gate_xnor | 4 | PASS |
| 01H | tb_logic_gates | 4 | PASS |
| 02 | tb_half_adder | 4 | PASS |
| 03 | tb_full_adder | 8 | PASS |
| 04 | tb_ripple_adder4 | 512 | PASS |
| 05 | tb_dff_enable | 7 | PASS |
| 06 | tb_counter4 | 21 | PASS |
| 07 | tb_decade_counter | 24 | PASS |
| 08 | tb_accumulator4 | 777 | PASS |
| 09 | tb_add_sub_n | 512 | PASS |
| **Total** | **16 benches** | **1,895** | **PASS** |

Lab 01A was performed interactively with the workspace wizard, two source files, testbench top selection, waveform viewer, and simulation run. The other labs were compiled into independently named libraries and run using the Active-HDL GUI simulator with `+access +r`, separate ASDB database paths and transcripts. The initial Lab 09 compilation identified a missing dependent module in the local staging folder; including the half-adder and full-adder files from its manifest resolved the warning. All final compilations had zero errors and zero warnings. Each completed bench printed its PASS marker and expected check count. Native Active-HDL artifacts remain local/private. The `evidence/` directory contains the earlier Icarus Verilog simulation logs and VCDs (not Aldec screenshots).

No board-specific implementation, timing closure or operation on an FPGA is claimed.
