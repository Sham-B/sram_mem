# SRAM Memory Module using Verilog HDL (Vivado)

# Overview
This project implements a simple SRAM (Static Random Access Memory) system using Verilog HDL in Xilinx Vivado.

The design includes:
* SRAM memory block
* Controller module for read/write control
* Top-level integration module
* Testbench for simulation verification

The SRAM performs synchronous read and write operations using clock-driven logic.

The objective of this project is to understand:
* SRAM architecture basics
* Synchronous memory operations
* Controller-based memory access
* Modular RTL design
* Verilog simulation and waveform analysis
* FPGA-oriented design methodology

# Working Principle
The project works in the following stages:

1. Controller Module
   * Receives command input (cmd)
   * Generates write enable signal (we)

2. SRAM Memory Block
   * Stores 8-bit data
   * Uses 4-bit address lines
   * Supports synchronous read/write operations

3. Read/Write Operation
   * cmd = 1  - Write operation
   * cmd = 0 - Read operation

4. Data Output

   * Outputs data from selected memory address

# Project Files

controller.v   - Generates write enable signal  
sram.v          - SRAM memory block  
top_sram.v   - Connects controller and SRAM  
tb_top_sram.v  - Testbench for simulation  

# Tools Used

* Xilinx Vivado 2024.1
* Verilog HDL
* XSim Simulator

# Simulation
The design was functionally verified using Vivado XSim.

Simulation verifies:
* Reset operation
* Write operation
* Read operation
* Address-based memory access
* Synchronous memory behavior

Example operations tested:
* Write 10101010 to address  2
* Write 11110000 to address  3
* Read data from address  2
* Read data from address  3

# Future Improvements
Planned future enhancements:

* FSM-based controller design
* Basys-3 FPGA implementation
* Output register integration
* Asynchronous read support

# Learning Outcomes
Through this project, the following concepts were learned:

* SRAM memory design
* Synchronous digital design
* Read/write memory operations
* RTL module integration
* Verilog testbench writing
* Simulation waveform debugging
* Hierarchical hardware design

# Author
Sham-B  
Electronics Engineering  ( VLSI Design & Technology )