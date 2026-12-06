# 5-Stage-Pipelined-RISC-V-Processor-
Implementing 5-stage pipeline microarchitecture of RV32I ISA on AMD Vivado. I used the textbook "Digital Design and Computer Architecture" Harris, Harris as reference for this project. As of now, i have implemented all instructions.
Changes to the original datapath:
1. Increased the width of ImmSrcD from [1:0] to [2:0] to accommodate U-type instructions.
2. Increased the width of ALUCOntrol from [2:0] to [3:0] to accommodate all insructions.
3. Connected ALUResultE signal to PCMux for Jalr instruction. Subsequently did changes to PCSrcE and PCMux to accomodate Jalr.
4. Sent additional flags (lts, ltu) along with Z flag for B-type instructions.
5. Connected the funct3 signal to Data Memory for lh, lb, lbu, lhu, sb, sh instructions.
6. Connected PCTarget signal to FinalResultMux for auipc instruction.
7. Connected ImmExt signal to FinalResultMux for lui instruction.
8. Added Control logic for U-type, Jalr instructions. 
9. Changed PCSrc logic to accommodate all B-type & J-type instructions.

I have also completed complete RTL to GDII physical design flow using LibreLane & achieved zero violations. 
Changes made during this process:
1. "EXTRA_EXCLUDED_CELLS": ["sky130_fd_sc_hd__dly*", "sky130_fd_sc_hd__clkdly*"]: In the slow-corner worst path, about half of the cell delay (roughly 15 of 30 ns)
was in repair buffers, and most of those were sky130 delay cells (`dlymetal6s4s`, `clkdlybuf4s25`, `dlygate4sd1`).
2. "DEFAULT_CORNER": "nom_ss_100C_1v60": The default optimization corner is the typical one (`nom_tt_025C_1v80`). The resizer stops when that corner meets timing, so the slow corner was never worked on directly.
3. Changed the set_max_fanout from 10 to 40: The register file writes on the falling clock edge, so its write path gets only half a period (12.5 ns at 25 ns). Each `ResultW` bit drives roughly 34 loads (the register-file flops, the forwarding muxes and an output port). With a fanout limit of 10, the tools built multi-stage buffer trees for each bit. In the worst path, 9.96 of 12.35 ns of cell delay was repair buffers.

Performance Metrics: Clock frequency: 40 MHz, Power: 13.6 mW, Area: 235.4k um2    
                     
Note: 
The SystemVerilog Design files are converted into Verilog using sv2v before running LibreLane.
While reproducing the work, replace the InstrMem.sv in design folder with InstrMem.sv in Physical Design folder as the previous file is not synthesizable due to initial keyword.

<img width="794" height="448" alt="Screenshot 2026-05-29 102828" src="https://github.com/user-attachments/assets/10fea452-d721-4a8b-be46-87bd05dfcf69" />

<img width="2720" height="1408" alt="image" src="https://github.com/user-attachments/assets/9b860f1c-6def-4543-947f-286bb44028d9" />
The above image was generated using AI.

<img width="1000" height="1015" alt="Top_Module" src="https://github.com/user-attachments/assets/cb7301d5-c3dc-4155-a082-abdf2bc1b628" />

