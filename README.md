# EC413 Digital Design Labs

Verilog coursework from Boston University's EC413, written in Vivado. This repo collects the labs where the design work is my own: gate-level adders, a parameterized ALU, and a small pipelined datapath.

> **Note:** These are course labs. Starter code and modules provided by the course (marked below) are not included. Some labs, such as the CPU labs, built on provided skeletons and are described below but not posted.

## Contents

| Folder | What it is | Key result |
|---|---|---|
| [`adders/`](adders) | 64-bit ripple-carry and carry-select adders in structural Verilog | Carry-select cut the critical path from 128 to 64 gate delays |
| [`parameterized-alu/`](parameterized-alu) | N-bit ALU built from 1-bit slices | Verified with directed edge cases and 100 random operations |
| [`pipelined-datapath/`](pipelined-datapath) | 3-stage pipelined register/ALU datapath | Write select and enable carried through each pipeline stage |
| [`forwarding.md`](forwarding.md) | Write-up of data forwarding I added to a course-provided pipelined CPU | Design notes only, no code |

## 64b-adders-rca-vs-csa/

Built from a 1-bit full adder constructed from AND, OR, and NOT gates, then scaled up with `generate`:

- `FA_1bit.v`: 1-bit full adder from basic gates
- `FA_4bit.v`, `FA_32bit.v`, `FA_64bit.v`: ripple-carry adders built from the blocks below them
- `FA_64b_CSA.v`: 64-bit carry-select adder. A 32-bit adder computes the lower half, two more 32-bit adders compute the upper half for carry-in 0 and 1, and a mux picks the correct one using the lower half's carry-out
- `FA_delay*.v`: the same adders using gates with modeled delays, used to measure timing
- `verification1.v`, `verification2.v`: testbenches checking the results against behavioral Verilog addition

**Timing (gate delays, simulated):**

| Adder | Gate delays |
|---|---|
| 64-bit ripple-carry | 128 |
| 64-bit carry-select | 64 |

The ripple-carry result matches expectation: 64 one-bit adders at two gate delays each. The carry-select adder halves the delay because its two upper halves compute in parallel, with the mux counted as zero delay.

## parameterized-alu/

An N-bit ALU (parameter `n`) built from one-bit slices, supporting MOV, NOT, AND, OR, ADD, and SUB.

- `alu_slice.v`: 1-bit ALU slice. Computes every operation in parallel and selects the result with a mux. Add and subtract share one full adder
- `ALU.v`: chains `n` slices, propagating carries, with a parameterized output register
- `xor_from_gates.v`: XOR from AND/OR/NOT, used to conditionally invert the B input so subtraction becomes addition of the two's complement
- `behav_mux.v`: behavioral multiplexer used to select each slice's result
- `param_reg.v`: parameterized register built from the course-provided D flip-flops

**Verification:** directed tests for each operation plus corner cases (signed overflow, carry-out with a zero result, negative overflow, subtracting zero), followed by 100 randomized operations. Waveforms for each operation are in `waveforms/`.

## pipelined-datapath/

A small 3-stage pipelined datapath, not a full CPU.

- `Pipeline.v`: pipeline registers for instruction fields, a register file with registered read outputs, an ALU stage, and writeback. Write select and write enable are passed down each stage, so each instruction writes to its own destination even while later instructions are already in earlier stages
- `PiplineTest_step3_TB.v`: testbench

Uses course-provided modules (not included): `nbit_reg`, `nbit_register_file`, and `Ideal_ALU`.

**Tests:** register file alone, then the full pipeline, checking that values move one stage per clock cycle, plus corner cases such as adding 1 to the largest positive value.

## forwarding.md

In a later lab I added data forwarding to a course-provided 5-stage pipelined MIPS CPU. The pipeline and hazard logic came with the lab, so no code is posted. I wrote:

- A forwarding unit comparing the ID/EX source registers against the EX/MEM and MEM/WB destinations
- Priority for the most recent result (EX/MEM over MEM/WB)
- Suppression of forwarding from register `$0`
- Gating of forwarding on each stage's register-write enable
- Forwarded values for store data as well as ALU operands

Verified by waveform: the ALU operand is replaced with the forwarded value when a dependent instruction follows closely.

## Tools

Vivado (simulation). Waveforms are screenshots from the Vivado simulator.

## Author

Layton Sahler, Boston University, Computer Engineering and Electrical Engineering
