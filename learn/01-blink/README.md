# Lesson 1: your first piece of hardware (a blinker)

**Goal:** understand the 4 ideas every chip is built from. Time: about 45 minutes.

## The 4 ideas

1. **Module.** A box with pins (inputs and outputs). `blink` has 2 inputs (`clk`, `rst_n`) and 1 output (`pin`). Our whole chip will be one big module made of smaller ones.
2. **Clock.** A signal that goes 0,1,0,1 forever, like a metronome. Hardware does its work on each "tick" (the rising edge, 0 to 1). At 60 MHz there are 60 million ticks per second.
3. **Register (`reg` + `always @(posedge clk)`).** Memory that updates only on a tick. `count <= count + 1` means "on the next tick, count becomes one more". All registers update at the same instant, in parallel. That is the big difference from normal programming.
4. **Reset.** Real chips wake up with random garbage in every register. `rst_n = 0` forces known values. The `_n` means "active when 0".

## Why this matters for our project

A pin engine is really "count exact ticks, then change a pin", over and over, with the counts and pin changes coming from a program instead of being fixed. UART at 1 Mbaud on a 60 MHz clock = hold each bit for exactly 60 ticks. This blinker is the smallest version of that.

## Read the files

| File | What it is |
|---|---|
| `blink.v` | The hardware (Verilog). Read the comments line by line. |
| `tb.v` | "Test bench": plugs the blinker in so tests can poke it. |
| `test_blink.py` | The test, in Python (cocotb). Starts the clock, resets, then checks the pin flips every 10 ticks. |
| `Makefile` | Lets you run everything with one command: `make` |

The test output looks like this (I ran it, it passes):

```
pin -> 1 after 9 ticks      <- first gap is short because of the reset tick
pin -> 0 after 10 ticks
pin -> 1 after 10 ticks
...
TESTS=1 PASS=1 FAIL=0
```

## Your hands-on task

1. **Predict:** if `HALF_PERIOD` were 60 and the clock were 60 MHz, how many times per second would `pin` go from 0 to 1? (Hint: one full blink = 2 × HALF_PERIOD ticks.)
2. **Change it:** make the blinker toggle every **4** ticks. Which two files must you change, and what line in each? (Hint: the number lives in two places, on purpose for now.)
3. **Break it on purpose:** in `blink.v`, delete the line `pin <= 0;` inside reset. What do you think the test would see before the first toggle? (Answer: `x`, meaning "unknown". This is the real-chip garbage problem.)

Reply in the thread with your answers. I'll run your change and show you the result.
