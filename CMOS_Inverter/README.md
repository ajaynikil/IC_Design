# CMOS Inverter Transient Simulation

## Overview
A static CMOS inverter designed in Xschem and verified using transient analysis in ngspice with Level-1 MOSFET models.

## Tools Used
* **Xschem** (Schematic capture & netlisting)
* **ngspice 42** (SPICE circuit simulation)
* **Ubuntu 24.04 LTS (WSL2)**

## Schematic Diagram
![CMOS Inverter Schematic](./cmos-inverter-schematic.png)

## Circuit Parameters
* **Supply Voltage ($V_{DD}$):** 1.8 V
* **Input Stimulus ($V_{in}$):** `PULSE(0 1.8 0 1n 1n 5u 10u)`
* **NMOS ($M_1$):** $W/L = 5\,\mu\text{m} / 0.18\,\mu\text{m}$, $V_{T0} = 0.7\,\text{V}$, $KP = 120\,\mu\text{A/V}^2$
* **PMOS ($M_2$):** $W/L = 5\,\mu\text{m} / 0.18\,\mu\text{m}$, $V_{T0} = -0.7\,\text{V}$, $KP = 50\,\mu\text{A/V}^2$

## Transient Simulation Results
![CMOS Inverter Transient Waveform](./cmos-inverter-transient.png)

* **Logic Inversion:** When $V_{in} = 0\,\text{V}$, $V_{out} = 1.8\,\text{V}$; when $V_{in} = 1.8\,\text{V}$, $V_{out} = 0\,\text{V}$.
* **Static Leakage Current:** $\approx 1.81\,\text{pA}$ in steady state.
