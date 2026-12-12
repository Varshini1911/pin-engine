# Lesson 1 test: check the pin flips exactly every HALF_PERIOD ticks.
import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles, RisingEdge, ReadOnly

HALF_PERIOD = 10  # must match tb.v


@cocotb.test()
async def pin_toggles_on_time(dut):
    cocotb.start_soon(Clock(dut.clk, 10, unit="ns").start())  # 100 MHz clock

    dut.rst_n.value = 0            # hold reset...
    await ClockCycles(dut.clk, 3)
    dut.rst_n.value = 1            # ...then let it run
    await RisingEdge(dut.clk)

    # Watch 5 toggles and count the ticks between each one.
    last = int(dut.pin.value)
    ticks = 0
    toggles = 0
    while toggles < 5:
        await RisingEdge(dut.clk)
        await ReadOnly()           # wait until values settle this tick
        ticks += 1
        now = int(dut.pin.value)
        if now != last:
            dut._log.info(f"pin -> {now} after {ticks} ticks")
            if toggles > 0:        # the first gap includes the reset tick
                assert ticks == HALF_PERIOD, f"expected {HALF_PERIOD}, got {ticks}"
            toggles += 1
            ticks = 0
            last = now
