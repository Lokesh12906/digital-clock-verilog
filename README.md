# Digital Clock in Verilog

This project implements a **24-hour digital clock** using **Verilog HDL**.
The clock counts hours, minutes, and seconds and displays them using
seven-segment display logic.

This version prioritizes **readability and clarity**, making it suitable
for beginners learning digital design and Verilog.

---

## Features

- 24-hour time format (HH:MM:SS)
- Hours, minutes, and seconds counter
- Seven-segment display decoder
- One decoder per digit (easy to understand)
- Reset and enable control
- Testbench with waveform verification

---

## Simulation Result

The following GTKWave waveform verifies the correct operation of the
digital clock and seven-segment outputs.

![GTKWave Simulation](screenshots/gtkwave_simulation1.png) 
![GTKWave Simulation](screenshots/gtkwave_simulation2.png)

---

## Tools Used

- Icarus Verilog
- GTKWave

---

## How to Run the Simulation

```bash
iverilog -o tb_clock.vvp clock.v tb_clock.v
vvp tb_clock.vvp
gtkwave clock.vcd
