
# 4-Bit ALU using Verilog

## Project Description
This project implements a 4-bit Arithmetic Logic Unit (ALU)
using Verilog HDL.

## Inputs
- a[3:0]: First 4-bit input
- b[3:0]: Second 4-bit input
- op[2:0]: Operation selector

## Outputs
- result[3:0]: ALU output
- carry: Carry/no-borrow flag
- zero: Indicates whether the result is zero

## Supported Operations
1. Addition
2. Subtraction
3. AND
4. OR
5. XOR
6. NOT A

## Two's Complement Subtraction
Subtraction is implemented using two's complement.

The two's complement of B is obtained by:
1. Inverting all bits of B.
2. Adding 1.

Therefore:

A - B = A + (~B) + 1

This allows the same adder circuit to perform
both addition and subtraction.

## Simulation
- Language: Verilog
- Simulator: Icarus Verilog
- Platform: EDA Playground

## Test Results
11 test cases are used to verify the ALU.
All 11 test cases are expected to pass.

The testbench checks arithmetic operations,
logic operations, overflow, negative subtraction,
and the zero flag.
