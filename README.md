# Design & FPGA Implementation of a Low-Power, High-Throughput 16-bit Signed MAC Unit

A low-power, high-throughput **16-bit signed Multiply–Accumulate (MAC) unit** designed in Verilog HDL and implemented on a Xilinx Zynq-7000 FPGA. Built as a core arithmetic building block for Digital Signal Processing (DSP) and Deep Neural Network (DNN) acceleration workloads, the architecture combines **Baugh–Wooley** signed multiplication with fast partial-product reduction and a **33-bit accumulator**.

## Key Features

- **16-bit Signed Multiplication:** Uses the **Baugh–Wooley algorithm** to generate signed partial products uniformly without sign-extension overhead.
- **High-Speed Reduction & Addition:** Structured for low critical-path delay using a **Dadda reduction tree** and **Carry Select Adder (CSLA)** stage.
- **33-bit Accumulator Register:** Accumulates signed 32-bit products into a 33-bit register to provide guard-bit headroom and maintain signed precision across consecutive MAC operations.
- **FPGA-Verified Design:** Synthesized, placed, routed, and verified for timing and switching-activity (SAIF) power estimation in Xilinx Vivado.

## Hardware & Tools

| Parameter | Details |
| :--- | :--- |
| **HDL** | Verilog |
| **EDA Tool** | Xilinx Vivado |
| **Target Board** | Digilent ZedBoard (Zynq-7000) |
| **FPGA Part** | `xc7z020clg484-1` |
| **Data Width** | 16-bit signed inputs, 33-bit accumulator |

## Architecture Overview

1. **Partial Product Generation:** Two 16-bit two's-complement operands are processed using the Baugh–Wooley scheme to form a regular signed partial-product matrix.
2. **Partial Product Reduction:** Compressors (half and full adders) reduce the matrix depth to minimize combinational propagation delay.
3. **Final Addition & Accumulation:** The reduced product is summed and accumulated into a synchronous 33-bit register with clock and reset control.

## Post-Implementation Results

*Target: Zynq-7000 (`xc7z020clg484-1`)*

| Metric | Value |
| :--- | :--- |
| **Slice LUTs** | `[e.g., 412]` |
| **Slice Registers (FFs)** | `[e.g., 98]` |
| **DSP Slices** | `[e.g., 0 (LUT-based)]` |
| **Worst Negative Slack (WNS)** | `[e.g., +1.42 ns]` |
| **Max Frequency (Fmax)** | `[e.g., 116.5 MHz]` |
| **Total On-Chip Power** | `[e.g., 0.142 W]` |
| **Dynamic Power (SAIF)** | `[e.g., 0.038 W]` |

## Repository Contents

- `mac4.zip` — Verilog RTL modules, testbenches, and constraint (`.xdc`) files.
- `mac_reports.zip` — Vivado utilization, timing, and SAIF-based power reports.
- `README.md` — Project overview and implementation summary.

## Getting Started

1. Clone the repository and extract `mac4.zip`.
2. Open **Xilinx Vivado** and create a new RTL project targeting `xc7z020clg484-1` (ZedBoard).
3. Add the Verilog design sources, testbench files, and XDC constraints.
4. Run **Behavioral Simulation** to verify signed MAC outputs, then run **Synthesis** and **Implementation** to reproduce timing and power metrics.
