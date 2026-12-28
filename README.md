# UART-Communication-System
RTL Design and Functional Verification of a UART Communication System using Verilog HDL and Xilinx Vivado.
# UART Communication System Using Verilog HDL

# Project Overview

Design and development of a UART (Universal Asynchronous Receiver Transmitter) communication system using Verilog HDL.

This project explores serial communication, RTL design, finite state machines and functional verification.

# Architecture

The system consists of:

1. UART Transmitter
2. UART Receiver
3. Baud Rate Generator
4. UART Top Module
5. Testbench

# Design Features

- 8-bit serial data transmission
- Start and stop bit handling
- Configurable baud rate parameters
- FSM-based transmitter and receiver
- UART loopback architecture

# Project Directory

UART-Communication-System/
│
├── rtl/
│   ├── uart_tx.v
│   ├── uart_rx.v
│   ├── baud_generator.v
│   └── uart_top.v
│
├── testbench/
│   └── tb_uart.v
│
└── README.md


# Tools

- Verilog HDL
- Xilinx Vivado (planned simulation)

# Verification Plan

- UART transmission testing
- UART reception testing
- Loopback data comparison
- Start and stop bit verification
- Simulation waveform analysis

# Current Status

RTL source files and testbench prepared.

Vivado simulation and functional verification pending.

# Author

Kavinkumar | VLSI Design Enthusiast
