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
5. **Top Module** – Integrates all individual modules to form the complete APB-based SPI Master Controller.

## Features

- AMBA APB interface for register access and control.
- SPI Master functionality.
- Configurable clock polarity (CPOL).
- Configurable clock phase (CPHA).
- Configurable baud rate.
- Serial data transmission through MOSI.
- Serial data reception through MISO.
- Slave selection control.

## Verification

The design has been verified using individual module testbenches and a top-level testbench.

| Module | Verification Status |
|---|---|
| APB Interface | Passed |
| Slave Select | Passed |
| Baud Rate Generator | Passed |
| Shift Register | Passed |
| Top Module | Passed |

- Individual RTL modules were tested independently.
- The top-level testbench was used to verify module integration.
- All developed testbenches are simulated successfully in ModelSim/QuestaSim.

## Tools and Technologies

- Verilog HDL
- ModelSim / QuestaSim
- Git & GitHub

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
│   ├── tb_shift_register.v
│   └── tb_top_module.v
│
└── README.md
```

## Project Status

RTL implementation, individual module verification, and top-level integration testing have been completed successfully.

## Future Improvements

- Expand test coverage with additional SPI configurations and corner cases.
- Test different baud rate settings.
- Verify different SPI modes (Mode 0, 1, 2, and 3).
- Improve verification with assertions and more comprehensive test scenarios.

## Author

Siddharth
