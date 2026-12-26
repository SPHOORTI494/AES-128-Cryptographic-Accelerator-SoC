# AES-128 Cryptographic Accelerator SoC

**RTL-to-GDSII Implementation | Verilog | SKY130HD | Yosys | OpenROAD**

## 1. Project Overview

This project implements an AES-128 cryptographic accelerator System-on-Chip (SoC) with a UART-based interface and a complete RTL-to-GDSII implementation flow using the SKY130HD standard-cell library.

The design accepts a 128-bit encryption key and 128-bit plaintext through UART, performs AES-128 encryption, and transmits the resulting 128-bit ciphertext through the UART interface.

The implementation covers RTL design, synthesis, floorplanning, placement, clock-tree synthesis, routing, timing analysis, power estimation, and physical verification.

## 2. Key Features

- AES-128 encryption with an iterative architecture.
- 128-bit key and plaintext input.
- UART-based command, data, and ciphertext communication.
- Top-level six-state controller FSM.
- Separate UART receiver and transmitter controllers.
- Synthesizable Verilog RTL.
- SKY130HD standard-cell technology.
- Manual RTL-to-GDSII flow using Yosys and OpenROAD.
- Additional implementation using OpenROAD-flow-scripts (ORFS).
- Timing, area, power, and physical-design analysis.

## 3. System Architecture

The SoC consists of the following major blocks:

| Module | Function |
|---|---|
| AES Core | Performs AES-128 encryption |
| Key Expansion | Generates round keys |
| SubBytes | Performs nonlinear byte substitution |
| ShiftRows | Performs row-wise permutation |
| MixColumns | Performs column transformation |
| UART Receiver | Receives commands, key, and plaintext |
| UART Transmitter | Sends status and ciphertext |
| Top-Level Controller | Coordinates communication and encryption |

### Top-Level Controller FSM

The top-level controller uses six states:

| State | Function |
|---|---|
| IDLE | Waits for the incoming command |
| LOAD KEY | Receives the 128-bit encryption key |
| LOAD PLAINTEXT | Receives the 128-bit plaintext |
| WAIT AES | Waits for encryption completion |
| SEND STATUS | Initiates transmission of the completion status |
| SEND CIPHERTEXT | Transmits the 128-bit ciphertext |

The UART receiver and transmitter have their own independent control state machines.

## 4. Communication Protocol

The UART interface operates at **115200 baud**.

The transaction sequence is:

1. Receive command byte `0xAE`.
2. Receive the 128-bit encryption key.
3. Receive the 128-bit plaintext.
4. Execute AES-128 encryption.
5. Transmit status byte `0xAA`.
6. Transmit the 128-bit ciphertext.

The ciphertext is transmitted one byte at a time, most-significant byte first.

## 5. Technology and Implementation Tools

| Component | Technology / Tool |
|---|---|
| RTL | Verilog |
| Target PDK | SKY130HD |
| Synthesis | Yosys |
| Physical Design | OpenROAD |
| Automated Flow | OpenROAD-flow-scripts |
| Layout Inspection | KLayout |
| Timing Analysis | OpenSTA / OpenROAD |
| Physical Verification | KLayout-based DRC and LVS flow |

## 6. Design Constraints

| Parameter | Value |
|---|---:|
| Clock period | 20 ns |
| Target clock frequency | 50 MHz |
| Clock uncertainty | 0.2 ns |
| Input delay | 2 ns |
| Output delay | 2 ns |
| Die dimensions | 480.2 µm × 480.2 µm |
| Core dimensions | 460.2 µm × 460.2 µm |

The clock period represents the implementation constraint, not a measured maximum operating frequency.

## 7. Physical Design Results

The following are results from the manual implementation flow.

| Metric | Result |
|---|---:|
| Final setup WNS | +10.690 ns |
| Setup TNS | 0 ns |
| Final hold WNS | +0.160 ns |
| Hold TNS | 0 ns |
| Vectorless estimated power | 4.669 mW |
| VDD estimated IR drop | 0.0706 mV |
| VSS estimated IR drop | 0.0650 mV |

**Timing note:** The hold results are based on the available implementation timing analysis and should be interpreted in the context of the timing model and constraints used.

**Power note:** Power is a vectorless estimate, not a measured silicon power result.

## 8. Physical Verification

The project includes physical-design verification and final layout deliverables.

- Final GDSII generated and inspected using KLayout.
- LVS verification completed with matching extracted and reference netlists.
- DRC analysis performed during physical implementation.
- Additional ORFS implementation and routing reports retained for comparison.

Some implementation checks, including residual ORFS routing DRC violations and a maximum-slew violation in the manual flow, remain documented in the corresponding reports. Therefore, the project should not be described as having a fully DRC-clean final layout.



---

*This project is an educational RTL-to-GDSII implementation. The generated layout is not a fabricated or silicon-characterized chip.*
