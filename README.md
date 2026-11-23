# APB-Based SPI Master Controller

## Overview

This project implements an SPI (Serial Peripheral Interface) Master Controller using Verilog HDL with an AMBA APB (Advanced Peripheral Bus) interface.

The APB interface is used to configure and control the SPI Master, while the SPI controller handles serial data transmission and reception with an external SPI slave device.

## Architecture

The design consists of the following modules:

1. **APB Interface** – Handles APB transactions and provides configuration and control signals for the SPI Master.
2. **Slave Select** – Generates the slave select signal to select the SPI slave device during data transfer.
3. **Baud Rate Generator** – Generates the SPI clock (SCLK) and timing control signals based on the configured baud rate, clock polarity, and clock phase.
4. **Shift Register** – Performs parallel-to-serial data transmission through MOSI and serial-to-parallel data reception through MISO.
5. **Top Module** – Integrates all the individual modules to form the complete APB-based SPI Master Controller.

## Features

- AMBA APB interface for register access and control.
- SPI Master functionality.
- Configurable clock polarity (CPOL).
- Configurable clock phase (CPHA).
- Configurable SPI baud rate.
- Serial data transmission through MOSI.
- Serial data reception through MISO.
- Slave selection control.

## Tools and Technologies

- **HDL:** Verilog
- **Simulation:** ModelSim / QuestaSim
- **Version Control:** Git and GitHub

## Project Structure

```text
APB-SPI-Master/
│
├── rtl/
│   ├── APB_interface.v
│   ├── slave_select.v
│   ├── buad_rate_generator.v
│   ├── shift_register.v
│   └── top_module.v
│
└── README.md
```

## Project Status

RTL design and module integration are in progress. Testbench development and verification will be added in future updates.

## Future Updates

- Add individual module testbenches.
- Add top-level testbench.
- Verify APB transactions and SPI data transfers.
- Include simulation waveforms and verification results.
