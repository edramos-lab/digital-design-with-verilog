# Active-HDL 17.0: run a lab

Use Active-HDL only under the applicable license. Student Edition may be used for educational purposes. These examples do not distribute the software or claim vendor endorsement.

## Create one shared workspace (once)

Keep all 16 labs in one workspace and one design. Student Edition supports one design per workspace; each exercise remains independently testable. The archive supplies Verilog files and manifests, not a preconfigured or independently portability-tested `.aws` workspace.

## Lab 01A: AND gate (first exercise)

1. Select **File > New > Workspace**. Choose a workspace location and a name such as `Verilog_Book_Labs`; leave **Add New Design to Workspace** selected. Student Edition supports one design per workspace.
2. In New Design Wizard, select **Add existing resource files**. Click **Add Files**, select `labs/01a_gate_and/gate_and.v` and `tb_gate_and.v`, and make copies. Choose **VERILOG** for Default HDL Language; leave vendor/technology undefined for RTL simulation. Name the design `Verilog_Book_Labs`. Finish, optionally compiling when prompted.
3. Choose **Design > Compile All** if not already compiled. Inspect console for zero errors. Verilog source dependencies are listed in `files.f` for each lab.
4. Select `tb_gate_and` from **Top-Level selection** in the Design Browser. Choose **Simulation > Initialize Simulation** (F6). This is the testbench, not the synthesizable RTL top.
5. Select **File > New > Waveform**. In the Structure pane, right-click signal `a` and select **Add to Waveform**; repeat for `b` and `y`. The console can also add `add wave -noreg {/tb_gate_and/b} {/tb_gate_and/y}` after adding `a`.
6. Enter `run -all` in the Active-HDL simulator console, or choose **Simulation > Run**. Verify `PASS tb_gate_and checks=4` and the 40 ns stop time. The waveform should show `y=1` only from 30 to 40 ns.
7. Save the `.awc` waveform with a copy of its `.asdb` simulation database. To export a waveform graphic, choose **File > Export > Graphics**, select PNG and ensure time range includes the expected test vectors. Save the console transcript as evidence.

## Run the remaining labs in the same workspace

1. End the previous simulation (**Simulation > End Simulation**) before changing the sources or testbench top. Keep the existing workspace and design; do not create a fresh workspace for each gate.
2. In the Design Browser, add the source files listed in the next lab’s `files.f` to the shared design. Use its unique RTL module and testbench files. Some later labs reuse existing RTL modules (for example, the integrated gate lab and the full/ripple-carry adders); add each identical module definition only once to a given compiled library. If two exercises require differing definitions, keep them in separate compiled libraries within the same design and select the correct library-qualified testbench.
3. Compile the required source set and select the lab’s own testbench in **Top-Level selection**. Initialize simulation, add that bench’s signals and run to completion. Compare the independent testbench result and check count with [Active-HDL verification](Active_HDL_Verification.md).
4. Save a uniquely named `.awc` waveform, `.asdb` simulation database, and transcript for each exercise (for example, `01B_OR` or `03_Full_Adder`) so that running the next bench does not overwrite the evidence. Repeat for all labs in this same workspace.

The verified reference run used the GUI simulator: the AND gate was exercised interactively, and the other benches ran using separately compiled Verilog libraries and GUI macros. If using separate libraries, `asim +access +r -asdb <new_database.asdb> <library>.<testbench>` is useful to permit waveform read access. The verification results do not establish portability of a prebuilt workspace. In Student Edition on the tested installation, the standalone console simulator executable required by batch `vsim` was not available, so verification was performed in the GUI simulator instead.

Vendor reference: [Getting Started with Active-HDL](https://support.aldec.com/en/support/resources/documentation/articles/1054).
