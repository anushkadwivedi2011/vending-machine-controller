# Vending Machine Controller Using Moore and Mealy FSMs

## Overview

This project implements a vending machine controller using Verilog HDL and compares two Finite State Machine (FSM) architectures: Moore and Mealy.

The controller handles product selection, coin insertion, payment processing, product dispensing, change return and transaction cancellation. Both architectures implement the same functionality and are evaluated through RTL simulation and synthesis using Xilinx Vivado.

## System Specifications

### Available Products

| Product | Input Signal | Price |
|---|---|---:|
| Water Bottle | `item0` | ₹15 |
| Soft Drink | `item1` | ₹20 |
| Juice Can | `item2` | ₹25 |

**Accepted Coins:** ₹5 and ₹10

### Inputs

- `clk` – System clock
- `rst` – Reset
- `item0`, `item1`, `item2` – Product selection
- `coin5`, `coin10` – Coin insertion
- `cancel` – Transaction cancellation

### Outputs

- `dispense` – Product dispensing indication
- `change` – Change return indication
- `done` – Transaction completion indication

## Design and Implementation

Two FSM architectures were implemented independently:

- **Moore FSM:** Outputs depend only on the current state. The implementation consists of 16 encoded states.
- **Mealy FSM:** Outputs depend on the current state and inputs. The implementation consists of 13 encoded states.

The controller starts in the idle state, waits for product selection, accepts coins and processes the transaction. Once the inserted amount meets or exceeds the product price, the product is dispensed and any excess amount is returned as change.

The controller also supports transaction cancellation, returning the inserted amount and resetting to the idle state.

## Verification and Synthesis

Both RTL implementations were simulated using their respective Verilog testbenches to verify functional behaviour under different input conditions.

Synthesis was performed using Xilinx Vivado. Utilization reports and power reports were analyzed to compare hardware requirements and estimated power and thermal parameters.

## Comparative Results

| Parameter | Moore FSM | Mealy FSM | Reduction |
|---|---:|---:|---:|
| Number of States | 16 | 13 | 18.75% |
| Flip-flops | 5 | 4 | 20% |
| Slice LUTs | 21 | 17 | 19.05% |
| Total On-chip Power | 1.936 W | 1.025 W | 47.05% |
| Junction Temperature | 47.3°C | 36.8°C | 22.2% |

**Observation:** The Mealy implementation showed lower resource utilization, estimated on-chip power and junction temperature in the reported synthesis results.

## Repository Structure

- `docs/` – Project flowchart and FSM state diagrams
- `rtl/` – Moore and Mealy Verilog implementations
- `testbench/` – Simulation testbenches
- `results/` – Simulation waveforms, power reports and comparative analysis

## Tools and Technologies

- Verilog HDL
- Xilinx Vivado
- RTL Simulation and Synthesis
- Finite State Machine Design

## Research Publication

**Verilog HDL Implementation of FSM-Based Vending Machine Controllers: A Comparative Study of Moore and Mealy Architecture**

Published in the 2026 IEEE Chandigarh Subsection International Conference (CHANDICON).

**DOI:** [10.1109/CHANDICON70877.2026.11767675](https://doi.org/10.1109/CHANDICON70877.2026.11767675)

## Author

**Anushka Dwivedi**  
M.Tech – VLSI
