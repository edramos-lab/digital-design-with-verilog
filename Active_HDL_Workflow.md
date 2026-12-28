# Active-HDL 17.0: run a lab

Use Active-HDL only under the applicable license. Student Edition may be used for educational purposes. These examples do not distribute the software or claim vendor endorsement.

## Lab 01A: AND gate

1. Select **File > New > Workspace**. Choose a new workspace location and name; leave **Add New Design to Workspace** selected. Student Edition supports one design per workspace.
2. In New Design Wizard, select **Add existing resource files**. Click **Add Files**, select `labs/01a_gate_and/gate_and.v` and `tb_gate_and.v`, and make copies. Choose **VERILOG** for Default HDL Language; leave vendor/technology undefined for RTL simulation. Name the design `LAB01A`. Finish, optionally compiling when prompted.
3. Choose **Design > Compile All** if not already compiled. Inspect console for zero errors. Verilog source dependencies are listed in `files.f` for each lab.
4. Select `tb_gate_and` from **Top-Level selection** in the Design Browser. Choose **Simulation > Initialize Simulation** (F6). This is the testbench, not the synthesizable RTL top.
5. Select **File > New > Waveform**. In the Structure pane, right-click signal `a` and select **Add to Waveform**; repeat for `b` and `y`. The console can also add `add wave -noreg {/tb_gate_and/b} {/tb_gate_and/y}` after adding `a`.
6. Enter `run -all` in the Active-HDL simulator console, or choose **Simulation > Run**. Verify `PASS tb_gate_and checks=4` and the 40 ns stop time. The waveform should show `y=1` only from 30 to 40 ns.
7. Save the `.awc` waveform with a copy of its `.asdb` simulation database. To export a waveform graphic, choose **File > Export > Graphics**, select PNG and ensure time range includes the expected test vectors. Save the console transcript as evidence.

For each remaining lab, repeat with a fresh workspace and design, the files in its `files.f`, and its testbench top. See the verification table for expected checks. If compiling and simulating separate precompiled Verilog libraries, `asim +access +r -asdb <new_database.asdb> <library>.<testbench>` is useful to permit waveform read access. In Student Edition on the tested installation, the standalone console simulator executable required by batch `vsim` was not available, so verification was performed in the GUI simulator instead.

Vendor reference: [Getting Started with Active-HDL](https://support.aldec.com/en/support/resources/documentation/articles/1054).
