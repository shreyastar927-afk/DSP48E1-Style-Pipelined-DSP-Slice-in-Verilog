# DSP48E1-Verilog
A modular Verilog implementation of a DSP48E1-style DSP slice featuring pipelined arithmetic, pre-adder, multiplier, ALU, operand multiplexers, FSM control, and comprehensive simulation testbenches.
---

## Overview

Digital Signal Processing (DSP) slices are specialized hardware blocks widely used in modern FPGAs to accelerate arithmetic-intensive operations such as multiplication, multiply-accumulate (MAC), digital filtering, FFTs, and matrix computations.

This project implements a simplified DSP48E1-inspired architecture using Verilog HDL, emphasizing modular design, pipelining, and sequential control through an FSM.

---

## Features

- Modular RTL implementation
- Pipelined datapath architecture
- Input Register Bank
- Configurable Pre-Adder
- Signed 25 × 18 Multiplier
- Operand Multiplexers (X, Y, Z)
- Arithmetic Logic Unit (ALU)
- Output Register
- FSM-based Control Unit
- Multiply-Accumulate (MAC) Operation
- Signed Arithmetic Support
- GTKWave Simulation Support
- Icarus Verilog Compatible

---

# Architecture

```
                 +----------------------+
                 |    Input Registers   |
                 | A  B  C  D Registers |
                 +----------+-----------+
                            |
                            v
                    +---------------+
                    |   Pre-Adder   |
                    |  A+D / A-D /A |
                    +-------+-------+
                            |
                            v
                    +---------------+
                    |  Multiplier   |
                    |   (25 × 18)   |
                    +-------+-------+
                            |
                            v
              +-----------------------------+
              |        Operand MUXes        |
              |      X      Y      Z        |
              +--------------+--------------+
                             |
                             v
                    +---------------+
                    |      ALU      |
                    | Add/Sub/MACC  |
                    +-------+-------+
                            |
                            v
                   +----------------+
                   | Output Register|
                   |      PREG      |
                   +----------------+
                            |
                            v
                       Final Output
```

---

# Datapath Pipeline

```
Input Registers
       │
       ▼
Pre-Adder
       │
       ▼
Multiplier
       │
       ▼
Operand MUX
       │
       ▼
ALU
       │
       ▼
Output Register
       │
       ▼
Output P
```

---

# Project Structure

```
DSP48E1-Verilog/
│
├── rtl/
│   ├── input_reg_bank.v
│   ├── pre_adder.v
│   ├── multiplier.v
│   ├── operand_mux.v
│   ├── alu_unit.v
│   ├── output_reg.v
│   ├── dsp_data_path.v
│   ├── dsp_fsm.v
│   └── dsp_slice_top.v
│
├── testbench/
│   └── tb_dsp_top.v
│
├── waveforms/
│
└── README.md
```

---

# Module Descriptions

## 1. Input Register Bank

Stores the incoming operands before computation begins.

**Inputs**

- data_a
- data_b
- data_c
- data_d

**Outputs**

- a_reg
- b_reg
- c_reg
- d_reg

Supports independent clock enables for each register.

---

## 2. Pre-Adder

Performs arithmetic before multiplication.

Supported operations:

| INMODE | Operation |
|---------|-----------|
| 00 | Pass A |
| 01 | A + D |
| 10 | A − D |

Output:

```
AD = A ± D
```

---

## 3. Multiplier

Performs signed multiplication.

```
M = AD × B
```

Supports:

- Signed arithmetic
- Registered output
- Clock enable

---

## 4. Operand Multiplexers

Three multiplexers select operands supplied to the ALU.

### X MUX

Selects:

- Zero
- Concatenated A:B
- Multiplier output

### Y MUX

Selects:

- Zero
- Multiplier output
- C Register

### Z MUX

Selects:

- Zero
- Previous Output (P)
- C Register

---

## 5. Arithmetic Logic Unit (ALU)

Supported operations:

| ALU_SEL | Operation |
|----------|-----------|
| 00 | Z + (X + Y) |
| 01 | Z − (X + Y) |
| 10 | X + Y |

The default implementation performs Multiply-Accumulate (MAC).

---

## 6. Output Register

Stores the final ALU output.

```
P <= ALU_RESULT
```

The register is clock-enabled and supports synchronous reset.

---

## 7. Datapath

Integrates all processing modules into a complete DSP pipeline.

Responsible for routing data between:

- Register Bank
- Pre-Adder
- Multiplier
- Operand MUX
- ALU
- Output Register

---

## 8. FSM Controller

Controls the datapath through sequential states.

State sequence:

```
IDLE
   │
   ▼
LOAD_AB
   │
   ▼
PRE_ADD
   │
   ▼
MULTIPLY
   │
   ▼
ACCUMULATE
   │
   ▼
DONE
```

---

# Simulation

Compile:

```bash
iverilog -s tb_dsp_top -o sim.out rtl/*.v testbench/tb_dsp_top.v
```

Run:

```bash
vvp sim.out
```

View waveform:

```bash
gtkwave dump.vcd
```

---

# Test Cases

| Test Case | Description | Expected Output | Status |
|------------|-------------|----------------:|:------:|
| Basic Multiplication | 10 × 5 | 50 | ✅ |
| Signed Multiplication | -10 × 5 | -50 | ✅ |
| Zero Multiplication | 0 × 5 | 0 | ✅ |
| Multiply-Accumulate (MAC) | 50 + (2 × 5) | 60 | ✅ |
| Pre-Adder | (10 + 2) × 5 | 60 | ✅ |
| Pre-Adder + MAC | 60 + (2 + 2) × 5 | 80 | ✅ |

---

# Waveform Verification

Simulation was verified using GTKWave.

The following functionality was validated:

- Register loading
- FSM state transitions
- Pre-Adder operation
- Signed multiplication
- Operand routing
- ALU arithmetic
- Output register update
- Multiply-Accumulate operation

---

# Applications

- Digital Signal Processing
- FIR Filters
- IIR Filters
- FFT Accelerators
- Matrix Multiplication
- Neural Network Accelerators
- FPGA DSP Blocks
- Embedded Signal Processing

---

# Future Improvements

- Additional DSP48E1 ALU operations
- Dynamic OPMODE control
- Pattern Detector
- SIMD support
- Carry Cascade
- Saturation Arithmetic
- Overflow Detection
- FPGA Synthesis Support
- Timing Analysis
- SystemVerilog Assertions

---

# Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- Visual Studio Code

---

# Authors

**Shreya**

B.Tech Electronics and Communication Engineering (ECE)

National Institute of Technology Karnataka (NITK), Surathkal

**Vaishnavi**

B.Tech Electrical and Electronics Engineering (EEE)

National Institute of Technology Karnataka (NITK), Surathkal

---

## License

This project is released under the MIT License.
