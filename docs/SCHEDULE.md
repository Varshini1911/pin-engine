# Schedule: Dec 12 to Dec 30, 2026

Target on Dec 30: one complete, working pin engine (scaling to 2 to 4 if area and time allow), loaded over SPI, running UART, SPI and I2C in simulation, with a passing GDS at 8x4 and first docs.
The official competition deadline is Jan 18, 2027, so Dec 31 to Jan 18 is buffer for more verification, more protocols and the write-up.

Each day: a short lesson, one hands-on task for you, and the code it produces lands in this repo.

| Day | Date | Lesson (what you learn) | Hands-on result |
|---|---|---|---|
| 1 | Sat Dec 12 | Verilog basics: module, clock, register, reset | `learn/01-blink` passes; you change and re-run it |
| 2 | Sun Dec 13 | Testing with cocotb + reading waveforms; GitHub repo + Codespaces | Repo live on GitHub, CI green; you write your own test |
| 3 | Mon Dec 14 | Shift registers + state machines; how UART works | `learn/02-uart-tx`: a fixed-function UART TX |
| 4 | Tue Dec 15 | What an instruction set is; designing ours | `docs/isa.md` v1 + `tools/isa.py` |
| 5 | Wed Dec 16 | Assemblers: text to bits | `tools/pemasm.py` assembles `programs/uart_tx.pasm` |
| 6 | Thu Dec 17 | Reference model: a Python copy of the chip | `tools/pemsim.py` runs UART TX; **ISA frozen** |
| 7 | Fri Dec 18 | Engine part 1: program counter, memory, JMP, SET | `src/engine.v` runs SET/JMP loops |
| 8 | Sat Dec 19 | Engine part 2: OUT, IN, shift registers, delay, side-set | UART TX runs on the engine in sim |
| 9 | Sun Dec 20 | WAIT (edges, timeout), FIFOs, PUSH/PULL | UART RX runs in sim |
| 10 | Mon Dec 21 | Lockstep testing: RTL vs model every tick | `test/test_lockstep.py` passes |
| 11 | Tue Dec 22 | SPI as a protocol, and our host SPI loader | Programs loaded over SPI in sim |
| 12 | Wed Dec 23 | Synthesis and area: does it fit? First GDS run | Area report + GDS action run (SRAM question sent to Discord) |
| 13 | Thu Dec 24 | SPI controller program | `programs/spi_master.pasm` passes |
| 14 | Fri Dec 25 | Light day: catch up | Anything behind |
| 15 | Sat Dec 26 | Open-drain pins; I2C | `programs/i2c_master.pasm` passes |
| 16 | Sun Dec 27 | Multiple engines, pin crossbar, event bus | 2 to 4 engines run together |
| 17 | Mon Dec 28 | "Unplanned protocol" demo (WS2812) + random tests | WS2812 passes; random program tests run |
| 18 | Tue Dec 29 | Gate-level sim + full GDS + precheck at 8x4 | All CI green |
| 19 | Wed Dec 30 | Docs: architecture, ISA, how to write a program | Tagged `v0.1` |

If a day slips, we cut in this order: number of engines (keep 1 to 2), then the event bus, then WS2812. UART, SPI and I2C stay.
