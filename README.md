# Pulse Generator

A pulse generator with configurable HIGH duration and period, written in Verilog.

- `PULSE_DURATION`: clock cycles the output is HIGH
- `PULSE_PERIOD`: total clock cycles per pulse (maximum 256)

Reset is synchronous and active-high. The first pulse starts on the first rising clock edge after reset is released.

## Files

- `pulse_generator.v`: design
- `tb_pulse_generator.v`: testbench
- `create_project.tcl`: creates the Vivado project and starts the simulation
- `Pulse_Generator_Report.docx`: report

## Run in Vivado

    vivado -mode batch -source create_project.tcl

## Results (Vivado 2025.2 XSim)

| DURATION | PERIOD | HIGH cycles | LOW cycles |
|---|---|---|---|
| 3 | 10 | 3 | 7 |
| 5 | 8 | 5 | 3 |
| 1 | 4 | 1 | 3 |

![Waveform](waveform.png)
