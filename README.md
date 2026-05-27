# 4-Bit Universal Adder (Adder-Subtractor)

## Overview
This project implements a **4-Bit Universal Adder** in Verilog. It is a combinational logic circuit capable of performing both addition ($A + B$) and subtraction ($A - B$) on two 4-bit binary numbers. The operation is controlled by a single mode selector bit (`M`). 

The design leverages **2's complement arithmetic** to perform subtraction using the same hardware block used for addition, making it highly efficient.

## Features
* **Selectable Operation:** Controlled via the Mode (`M`) input.
  * `M = 0`: Addition ($A + B$)
  * `M = 1`: Subtraction ($A - B$)
* **Structural Design:** Built by cascading 1-bit Full Adders and using XOR gates as controlled inverters.
* **Overflow / Borrow Detection:** Includes a `Cout` (Carry-Out) signal to indicate arithmetic overflow during addition or a positive/negative state during subtraction.
* **Fully Verified:** Includes a comprehensive testbench that validates positive numbers, negative results, and edge cases.

## File Structure
* `univ_adder.v` : The core design file. Contains two modules:
  * `full_adder`: A standard 1-bit full adder building block.
  * `univ_adder`: The top-level 4-bit universal adder module.
* `univ_adder_tb.v` : The simulation testbench file. It applies various test vectors (both addition and subtraction) to verify the logic.

## How It Works
The core trick of this circuit relies on XOR gates and the initial carry-in:
1. **Addition (`M = 0`):** The XOR gates act as transparent buffers ($B \oplus 0 = B$). The initial carry-in is `0`. The Full Adders calculate $A + B + 0$.
2. **Subtraction (`M = 1`):** The XOR gates act as inverters ($B \oplus 1 = \bar{B}$), generating the 1's complement of B. The initial carry-in is `1`. The Full Adders calculate $A + \bar{B} + 1$, which is mathematically identical to $A - B$ (2's complement subtraction).

## How to Run (Xilinx Vivado)
1. Create a new RTL project in Vivado.
2. Click **Add Sources** -> **Add or create design sources** and add `univ_adder.v`.
3. Click **Add Sources** -> **Add or create simulation sources** and add `univ_adder_tb.v`.
4. In the **Sources** panel, expand `Simulation Sources` (`sim_1`).
5. Right-click on `univ_adder_tb.v` and select **Set as Top** (ensure the green hierarchy icon appears next to it).
6. Click **Run Simulation** -> **Run Behavioral Simulation**.
7. Observe the waveforms!

![RTL Schematic](RTL_adder.png)

## Interpreting the `Cout` Signal
The meaning of the `Cout` (Carry Out) bit changes depending on the mode:
* **Addition (`M = 0`):** * `Cout = 1`: Overflow occurred (Result > 15).
  * `Cout = 0`: Normal operation.
* **Subtraction (`M = 1`):** * `Cout = 1`: The result is **positive** ($A \ge B$).
  * `Cout = 0`: A borrow was needed ($A < B$). The result is **negative** and represented in 2's complement form.
