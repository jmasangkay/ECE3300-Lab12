# ECE 3300 - Lab 12: Morse Code Terminal

## Overview
The purpose of this lab is to convert Morse code into ASCII characters and transmit them through UART to a computer terminal. This lab builds upon Lab 11 by replacing the seven-segment display output system with UART communication using PuTTY.

## Design Components
- Morse code decoder
- 5-bit shift register
- 3-bit symbol counter
- Synchronous ROM lookup table
- FIFO buffer
- UART transmitter
- UART receiver
- Baud rate timer
- Top-level module

## Morse-to-UART Block Diagram

![Morse-to-UART Block Diagram](Diagram/Morse-to-UART%20Block%20Diagram.png)(https://github.com/jmasangkay/ECE3300-Lab12/blob/main/Diagram/Morse-to-UART%20Block%20Diagram.png)

## Board Controls

| Button | Function |
|---|---|
| BTNC | Enter dots and dashes |
| BTND | Reset the system |

## UART Configuration

| Setting | Value |
|---|---|
| COM Port | COM5 |
| Baud Rate | 9600 |
| Data Bits | 8 |
| Stop Bits | 1 |
| Parity | None |
| Flow Control | None |

## Simulation Results

### UART Testbench
![UART Testbench](Simulations/lab12-1.png)(https://github.com/jmasangkay/ECE3300-Lab12/blob/main/Simulation/Simulation_Lab%2012/Screenshot%202026-12-09%20195151.png) 
![UART Testbench](Simulations/lab12-1.png)(https://github.com/jmasangkay/ECE3300-Lab12/blob/main/Simulation/Simulation_Lab%2012/Screenshot%202026-12-09%20195202.png)

### Morse-to-UART Integration Testbench
![Integration Testbench](Simulations/lab12-2.png)(https://github.com/jmasangkay/ECE3300-Lab12/blob/main/Simulation/Simulation_Lab%2012/Screenshot%202026-12-09%20201146.png)
![Integration Testbench](Simulations/lab12-2.png)(https://github.com/jmasangkay/ECE3300-Lab12/blob/main/Simulation/Simulation_Lab%2012/Screenshot%202026-12-09%20201159.png)

## FPGA Testing Results

| Character | Morse Code | Result |
|---|---|---|
| E | . | Passed |
| T | - | Passed |
| A | .- | Passed |
| S | ... | Passed |
| C | -.-. | Passed |
| Space | Word Gap | Passed |

## PuTTY Terminal Output

The decoded Morse code characters were successfully
transmitted from the Nexys A7-100T FPGA to PuTTY
using UART communication at 9600 baud through COM5.

![PuTTY Terminal Output](Simulations/lab12-putty.png)(https://github.com/jmasangkay/ECE3300-Lab12/blob/main/PuTTy/PuTTY.png)

## Video Demonstration

[Watch Lab 12 FPGA Demonstration](https://drive.google.com/file/d/1D0bK2f-QFr8f5biAgkcE_nUuUHMf-urz/view?usp=drivesdk)

## Software and Hardware
- Vivado 2022.2
- Verilog HDL
- Nexys A7-100T FPGA
- PuTTY
- USB Serial Communication

## Conclusion
This lab successfully demonstrated Morse code decoding and UART communication. Morse code was entered using the FPGA buttons, converted into ASCII, and transmitted to PuTTY through a USB serial connection operating at 9600 baud.
