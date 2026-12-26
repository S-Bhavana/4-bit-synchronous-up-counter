# 4-Bit Synchronous Binary Up Counter

## Project Overview

This project implements a 4-bit synchronous binary up counter using D flip-flops and combinational logic gates in Logisim Evolution, and Verilog HDL.

The counter increments its binary value on every rising edge of the common clock signal. It counts from `0000` (0) to `1111` (15), then automatically rolls over to `0000`.

## Tools Used

- Logisim Evolution
- Verilog HDL
- Icarus Verilog
- GTKWave
- Visual Studio Code

## Components Used (Logisim)

- 4 D Flip-Flops
- 1 Clock
- 1 Reset input
- AND gates
- XOR gates
- NOT gates
- 4 Output LEDs

## Working Principle

All four D flip-flops share a common clock, making this a synchronous counter.

The next-state logic determines the value stored by each flip-flop at the next rising clock edge.

### Boolean Equations

- D0 = NOT(Q0)
- D1 = Q1 XOR Q0
- D2 = Q2 XOR (Q1 AND Q0)
- D3 = Q3 XOR (Q2 AND Q1 AND Q0)

### Synchronous Reset

An active-high synchronous reset is implemented.

When `RESET = 1`, all next-state inputs become zero. The counter resets to `0000` at the next rising clock edge.

When `RESET = 0`, normal counting continues.

## Verilog Implementation

The same 4-bit synchronous up counter was implemented using Verilog HDL.

The design uses:
- `always @(posedge clk)` for positive-edge-triggered operation.
- Non-blocking assignments (`<=`) for sequential logic.
- A 4-bit output register (`count[3:0]`).
- An active-high synchronous reset.

## Counting Sequence

`0000 → 0001 → 0010 → 0011 → 0100 → ... → 1111 → 0000`

## Simulation and Testing

### Logisim Evolution

The following operations were tested:
- Normal binary counting
- Bit transitions
- Carry propagation (`0111 → 1000`)
- Maximum count (`1111`)
- Rollover (`1111 → 0000`)
- Synchronous reset

### Verilog Simulation

The Verilog design was compiled and simulated using Icarus Verilog.

The testbench verifies:
- Initial reset operation
- Sequential counting
- Reset during operation

GTKWave was used to observe the clock, reset, and counter output waveforms.

## Circuit Diagram

![4-Bit Synchronous Up Counter](./4-bit%20counter%20circuit.png)

## Project Files

| File | Description |
|---|---|
| `4_Bit_Synchronous_Up_Counter.circ` | Logisim circuit design |
| `counter.v` | Verilog counter implementation |
| `counter_tb.v` | Verilog testbench |
| `counter.vcd` | Simulation waveform output |

## Learning Outcomes

- Understanding D flip-flops and sequential circuits
- Designing synchronous counters
- Deriving Boolean next-state equations
- Understanding XOR-based toggle logic
- Implementing synchronous reset
- Learning Verilog module and testbench development
- Compiling, simulating, and analysing waveforms

### Waveform Results

**1. Initial reset and counting**

![Initial Counting](./waveform_initial_counting.png)

**2. Reset during counting**

![Reset During Counting](./waveform_reset_during_counting.png)

## Author

EEE Undergraduate Student
