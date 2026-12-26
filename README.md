# 4-Bit Synchronous Binary Up Counter

## Project Overview
This project implements a 4-bit synchronous binary up counter using D flip-flops and combinational logic gates in Logisim Evolution.

The counter increments its binary value on every rising edge of the common clock signal. It counts from 0000 (0) to 1111 (15), then automatically rolls over to 0000.

## Tools Used
- Logisim Evolution

## Components Used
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

When RESET = 1, all next-state inputs become zero. The counter resets to 0000 at the next rising clock edge.

When RESET = 0, normal counting continues.

## Counting Sequence

0000 → 0001 → 0010 → 0011 → 0100 → ... → 1111 → 0000

## Simulation and Testing
The following operations were tested in Logisim Evolution:

- Normal binary counting
- Bit transitions
- Carry propagation (0111 → 1000)
- Maximum count (1111)
- Rollover (1111 → 0000)
- Synchronous reset

## Circuit Diagram

## Circuit Diagram

![4-Bit Synchronous Up Counter](./4-bit%20counter%20circuit.png)

## Learning Outcomes
- Understanding D flip-flops and sequential circuits
- Designing synchronous counters
- Deriving Boolean next-state equations
- Understanding XOR-based toggle logic
- Implementing synchronous reset
- Simulating and testing digital circuits

## Author
EEE Undergraduate Student
