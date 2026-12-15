# SPI Master Controller Design using Verilog HDL

## Project Overview

This project implements an 8-bit SPI Master Controller using Verilog HDL.

The design supports serial data transmission and reception using SPI Mode 0 (CPOL = 0, CPHA = 0).

The design is verified through simulation and loopback testing.

## Features

- 8-bit serial data transfer
- SPI Master implementation
- MSB-first data transmission
- MOSI and MISO communication
- Serial Clock (SCLK) generation
- Chip Select (CS) control
- Configurable clock divider
- Busy and Done status signals
- Loopback verification
- GTKWave waveform analysis

## SPI Signals

| Signal | Description |
|---|---|
| MOSI | Master Out Slave In |
| MISO | Master In Slave Out |
| SCLK | Serial Clock |
| CS | Chip Select |

## Project Structure

| File | Description |
|---|---|
| spi_master.v | SPI Master RTL design |
| spi_tb.v | SPI Master testbench |
| spi_wave.vcd | Simulation waveform |

## Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- Visual Studio Code

## Simulation

Compile:

```bash
iverilog -o spi_sim spi_master.v spi_tb.v
```

Run:

```bash
vvp spi_sim
```

Open waveform:

```bash
gtkwave spi_wave.vcd
```

## Verification Results

Loopback test:

- Transmitted Data: A5
- Received Data: A5
- Result: SPI LOOPBACK TEST PASSED

## Learning Outcomes

- Understanding SPI serial communication.
- Implementing SPI Master logic.
- Understanding MOSI, MISO, SCLK and CS signals.
- Writing Verilog testbenches.
- Performing RTL simulation and waveform analysis.

## Author

Sweta Mishra

B.Tech - Electronics and Communication Engineering