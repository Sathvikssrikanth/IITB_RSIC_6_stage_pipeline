# IITB-RISC-26: 6-Stage Pipelined Processor

A 16-bit, 8-register pipelined processor written in VHDL, with data forwarding, hazard detection and 2-bit dynamic branch prediction. Built for **EE-739: Processor Design**, IIT Bombay, under **Prof. Virendra Singh**.

## Features

- Six stages: IF → ID → RR → EX → MEM → WB
- 8 × 16-bit registers (R0 holds the PC)
- Carry (C) and Zero (Z) flags, with predicated ADD/NAND instructions
- Multi-register transfers: `LM`, `SM`, `LMF`, `SMF`
- Forwarding, stalling and flushing
- 16-entry branch predictor with branch target storage
- Separate instruction and data memories, byte-addressed with 16-bit accesses

## Pipeline

| Stage | Function |
|---|---|
| IF | Fetch instruction, select next PC (sequential, predicted, branch/jump or register target) |
| ID | Decode, extend immediate, generate control signals |
| RR | Read register operands |
| EX | ALU operation, branch resolution, address calculation |
| MEM | Data memory read/write |
| WB | Write ALU result, load data or link address |

Pipeline registers (IF/ID, ID/RR, RR/EX, EX/MEM, MEM/WB) carry data and control signals together.

### Processor Datapath

The complete processor datapath, showing the integration of the pipeline stages, forwarding paths, control signals and hazard unit.

![Complete IITB-RISC-26 Processor Datapath](images/IITB_RISC_26_FINAL.webp)

## Instruction Set

### Formats

| Type | [15:12] | [11:9] | [8:6] | [5:0] |
|---|---|---|---|---|
| R | Opcode | RA | RB | RC [5:3], Complement [2], CZ [1:0] |
| I | Opcode | RA | RB | 6-bit signed immediate |
| J | Opcode | RA | imm [8:6] | imm [5:0] (9-bit field) |

### ADD and NAND variants

`C̄` is the complement bit. When set, RB is inverted before the operation.

| C̄ | CZ | ADD (`0001`) | NAND (`0010`) | Behaviour |
|---|---|---|---|---|
| 0 | 00 | ADA | NDU | Always execute |
| 0 | 10 | ADC | NDC | Execute if C = 1 |
| 0 | 01 | ADZ | NDZ | Execute if Z = 1 |
| 0 | 11 | AWC | – | Add with carry |
| 1 | 00 | ACA | NCU | Always, complemented RB |
| 1 | 10 | ACC | NCC | If C = 1, complemented RB |
| 1 | 01 | ACZ | NCZ | If Z = 1, complemented RB |
| 1 | 11 | ACW | – | Add with carry, complemented RB |

ADD instructions update C and Z. NAND instructions update Z only.

### Other instructions

| Mnemonic | Opcode | Operation |
|---|---|---|
| ADI | `0000` | RB = RA + imm6; updates C, Z |
| LLI | `0011` | RA = zero-extended imm9 |
| LW | `0100` | RA = Mem[RB + imm6]; updates Z |
| SW | `0101` | Mem[RB + imm6] = RA |
| LM / LMF | `0110` | Load multiple, base address in RA |
| SM / SMF | `0111` | Store multiple, base address in RA |
| BEQ | `1000` | If RA = RB, PC = PC + 2·imm6 |
| BLT | `1001` | If RA < RB, PC = PC + 2·imm6 |
| BLE | `1001`* | If RA ≤ RB, PC = PC + 2·imm6 |
| JAL | `1100` | RA = PC + 2; PC = PC + 2·imm9 |
| JLR | `1101` | RA = PC + 2; PC = RB |
| JRI | `1111` | PC = RA + 2·imm9 |

\* The assignment specification lists the same opcode for BLT and BLE.

**Multiple load/store:** bit 8 selects the flag variant. Bits [7:0] are the register mask, R0 to R7 from left to right. Transfers use consecutive addresses, from R7 down to R0, with the flag word first for LMF/SMF.

## Implementation

### Controller

- **Decoder:** combinational decode of register addresses, immediate and control signals.
- **Decoder Extend:** clocked block that passes signals through for normal instructions. For `LM/SM/LMF/SMF` it takes over, issuing one transfer per cycle and stalling fetch until done.

The controller integrates the instruction decoder and decoder-extend logic to generate the control signals required by the pipeline.

![Controller and Decoder Extend Architecture](images/Controller.webp)

### Program Counter and Register File

- PC advances by 2 and holds when `pc_en` is low.
- Two asynchronous read ports and one synchronous write port.
- R0 is updated from the PC through a dedicated path and is protected from normal writes.

### ALU and Flags

- 5-bit operation control.
- Predication is resolved inside the ALU: a failed condition drives `reg_write` low, so no stall or flush is needed.
- A single `jump` output covers taken branches and all jumps.
- Carry is obtained from bit 16 of a 17-bit addition.
- Address calculations, branches and jumps do not set the zero flag.
- The flag register stores C in bit 1 and Z in bit 0. SMF writes this word to memory and LMF restores it.

### Memories

- Byte addresses are shifted right by one to index 16-bit words.
- Instruction memory is a constant array (ROM).
- Data memory has synchronous writes and asynchronous reads.

## Hazard Handling

| Signals | Purpose |
|---|---|
| `ForwardAE`, `ForwardBE` | Forward newer results to the ALU inputs |
| `stallF`, `stallD`, `stallRD` | Hold PC and early pipeline registers (e.g. load-use) |
| `flushF`, `flushD`, `flushRD`, `flushE` | Insert bubbles |
| `mispredicted` | Flush the three wrong-path instructions |

## Branch Predictor

- 16 entries, indexed by `PC[4:1]`
- Each entry holds a 2-bit saturating counter, target address and valid bit
- Counters reset to *Weakly Not Taken* (`01`)
- Predicts taken in IF when the counter MSB and valid bit are set
- Updates when a branch or jump reaches EX
- The prediction is delayed three stages and compared with the actual outcome
- Predicted not taken but taken: normal PC selection supplies the target
- Predicted taken but not taken: PC is restored to the branch's PC + 2
- A correctly predicted branch incurs no penalty

### Branch Prediction and Recovery Logic

The branch prediction unit selects the predicted next PC during instruction fetch. The actual branch outcome from the execute stage is compared against the delayed prediction. On a misprediction, the wrong-path instructions are flushed and the PC is corrected.

![Branch Predictor Architecture](images/Branch%20Predictor.webp)

## Source Files

| File | Contents |
|---|---|
| `riscv_top.vhd` | Top-level integration |
| `alu.vhd` | ALU |
| `register_file.vhd` | Register file |
| `hazard_unit.vhd` | Forwarding, stall and flush logic |
| `mem_inst.vhd` | Instruction memory and test program |
| `tb_riscv_top` | Testbench |

> The `riscv` prefix is only a file name. The ISA is IITB-RISC-26, not RISC-V.
