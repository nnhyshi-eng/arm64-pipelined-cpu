# Pipelined 64-bit ARM Microprocessor (SystemVerilog)

A 5-stage pipelined 64-bit ARMv8 microprocessor implemented in SystemVerilog. Built progressively from a gate-level 32x64-bit register file, a 64-bit ALU, and a single-cycle baseline CPU, the final pipelined processor implements 10 ARM instructions with data forwarding and 1-cycle load/branch delay slots under strict structural hardware constraints (**50 ps** gate delays and **max 4-input** logic gates).

## Key Features
* **5-Stage Modular Pipeline:** Partitioned into dedicated SystemVerilog modules for **Instruction Fetch (IF)**, **Reg/Decode (ID)**, **Execute (EX)**, **Memory (MEM)**, and **Write Back (WB)**.
* **Data Forwarding Unit:** Resolves read-after-write (RAW) hazards by forwarding `EX` and `MEM` stage results directly to the end of the **Reg/Decode (`ID`)** stage (feeding the ALU, branch logic, and memory inputs while preserving `X31` as hardwired zero).
* **Delay-Slot Hazard Architecture:** Supports 1 delay slot following branch (`B`, `B.LT`, `BL`, `BR`, `CBZ`) and load (`LDUR`) instructions.
* **Structural Gate-Level Datapath:** Built entirely from explicit primitive gates (`AND`, `OR`, `NAND`, `NOR`, `XOR`, `NOT`) with a maximum of 4 inputs per gate, 50 ps propagation delay per gate, and all state-holding elements constructed from a standard positive-edge-triggered `D_FF` (with no clock gating). Control logic is implemented in RTL (`always_comb` / `always_ff`).
* **32x64-bit Register File:** Constructed structurally using a 5:32 enabled write decoder, 31 enabled 64-bit DFF registers (with `X31` hardwired to `0`), and two 64x32:1 read multiplexers.
* **64-bit ARM ALU:** Supports 3-bit `ALUControl` operations with 64-bit output and `Zero`, `Overflow`, `Carryout`, and `Negative` status flags.

## System Architecture

```mermaid
flowchart LR
    IF[1. IF<br/>Instruction Fetch] --> ID[2. ID<br/>Reg / Decode &<br/>Forwarding Muxes]
    ID --> EX[3. EX<br/>64-bit ALU]
    EX --> MEM[4. MEM<br/>Data Memory]
    MEM --> WB[5. WB<br/>Write Back]

    WB -.->|Write Data / Rd| ID
    EX -.->|EX Result| FWD[Forwarding Unit]
    MEM -.->|MEM Result| FWD
    FWD -.->|Forwarded Operands| ID
```

## Supported Instruction Set (ARMv8 Subset)
| Instruction | Operation | Notes |
| :--- | :--- | :--- |
| `ADDI Rd, Rn, Imm12` | `Reg[Rd] = Reg[Rn] + ZeroExtend(Imm12)` | Immediate addition |
| `ADDS Rd, Rn, Rm` | `Reg[Rd] = Reg[Rn] + Reg[Rm]` | Updates flags (`N, Z, C, V`) |
| `SUBS Rd, Rn, Rm` | `Reg[Rd] = Reg[Rn] - Reg[Rm]` | Updates flags (`N, Z, C, V`) |
| `LDUR Rd, [Rn, #Imm9]` | `Reg[Rd] = Mem[Reg[Rn] + SignExtend(Imm9)]` | 1-cycle load delay slot |
| `STUR Rd, [Rn, #Imm9]` | `Mem[Reg[Rn] + SignExtend(Imm9)] = Reg[Rd]` | Store to data memory |
| `B Imm26` | `PC = PC + SignExtend(Imm26 << 2)` | Unconditional branch (1 delay slot) |
| `B.LT Imm19` | `if (N != V) PC = PC + SignExtend(Imm19 << 2)` | Signed less-than branch (1 delay slot) |
| `BL Imm26` | `X30 = PC + 4; PC = PC + SignExtend(Imm26 << 2)` | Branch with link (1 delay slot) |
| `BR Rd` | `PC = Reg[Rd]` | Branch to register (1 delay slot) |
| `CBZ Rd, Imm19` | `if (Reg[Rd] == 0) PC = PC + SignExtend(Imm19 << 2)` | Compare & branch if zero (1 delay slot) |

## Verification (ModelSim)

Each subsystem (`regfile`, `alu`, single-cycle CPU, and 5-stage pipelined CPU) was verified in ModelSim using custom testbenches (`regstim.v`, `alustim.v`, and top-level CPU testbenches) across all provided ARM assembly benchmark programs:
* Confirmed back-to-back RAW hazards resolve accurately via `EX` and `MEM` forwarding into the `ID` stage.
* Verified `X31` zero-register protection, branch/load delay slots, and final architectural state (all 32 registers, PC, status flags, and data memory contents) across all benchmarks.

## Repository Structure
```text
├── rtl/         # SystemVerilog modules (pipeline stages, forwarding unit, control, 64-bit ALU, 32x64 regfile, instructmem.sv, datamem.sv)
├── tb/          # ModelSim testbenches and runlab.do scripts
├── benchmarks/  # ARM assembly benchmark programs (.arm / .mem)
└── waves/       # ModelSim wave configuration files (.do)
```

## Tools Used
* **HDL:** SystemVerilog / Verilog
* **EDA & Synthesis:** Intel Quartus Prime
* **Simulation:** ModelSim
````[cite: 59, 60, 61, 62]
