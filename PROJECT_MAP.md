# Project map: what each folder is for

```
pin-engine/
├── info.yaml          Tiny Tapeout settings: name, 8x4 tiles, 60 MHz, source file list
├── README.md          Template readme (we rewrite it at the end)
├── PROJECT_MAP.md     This file
├── src/               THE CHIP: Verilog that becomes silicon
│   ├── project.v      Top module tt_um_varshini1911_pinengine (still the template adder)
│   └── config.json    Chip-build settings (CLOCK_PERIOD 16 ns = 60 MHz)
├── test/              Tests for the chip (cocotb + Icarus), run by CI
├── learn/             Practice lessons, NOT part of the chip
│   └── 01-blink/      Lesson 1: module, clock, register, reset
├── tools/             (empty) Python: assembler, reference model, host library
├── programs/          (empty) Pin-engine programs: UART, SPI, I2C...
├── docs/              Docs for judges + our schedule
│   ├── info.md        Tiny Tapeout datasheet page
│   └── SCHEDULE.md    Day-by-day plan to Dec 30
├── .github/workflows/ Robots that run tests and build the chip on every push
└── .devcontainer/     Ready-made tool setup for GitHub Codespaces
```
