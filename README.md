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
- SPI Master operation.
- Configurable clock polarity (CPOL).
- Configurable clock phase (CPHA).
- Configurable SPI baud rate.
- Serial data transmission through MOSI.
- Serial data reception through MISO.
- Slave selection control.

## Verification

Individual module testbenches have been developed and simulated successfully.

| Module | Verification Status |
|---|---|
| APB Interface | Passed |
| Slave Select | Passed |
| Baud Rate Generator | Passed |
| Shift Register | Passed |
| Top Module | Testbench pending |

The individual RTL blocks have been verified independently using their respective testbenches. Top-level integration verification is currently in progress.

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
├── tb/
│   ├── tb_APB_interface.v
│   ├── tb_slave_select.v
│   ├── tb_buad_rate_generator.v
│   └── tb_shift_register.v
│
└── README.md
```

## Project Status

Individual RTL modules have been implemented and successfully verified through simulation. Top-level testbench development and full-system verification are pending.

## Future Work

- Develop and complete the top-level testbench.
- Verify complete APB-to-SPI data transmission and reception.
- Perform end-to-end integration testing.
- Document simulation waveforms and results.

## Author

Siddharth
