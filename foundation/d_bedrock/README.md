# `D:\d\foundation\d_bedrock\README.md`

## Power

- **[power](./power/README.md)** — Physical power sources, regulation, distribution, and availability.

## Reset

- **[reset](./reset/README.md)** — Physical reset mechanisms, sequencing, and initial hardware state.

## Clock Source

- **[clock_source](./clock_source/README.md)** — Physical clock sources, timing references, and clock distribution.

## Why Power & Physical Clocking Belong to the Physical Machine Foundation

A CPU cannot execute an instruction to turn on its own Vcore rail or start its own crystal oscillator—those are pre-execution physical preconditions (alongside the hardware RESET line).

Even when ACPI manages sleep states (S0–S5) or DVFS (frequency scaling), software is merely sending requests to a Board Management Controller, PMIC (Power Management IC), or PLL register—it never is the power or the clock.
