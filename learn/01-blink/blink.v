// Lesson 1: a "blinker" that toggles one pin every HALF_PERIOD clock ticks.
// This is the seed of the pin engine: an engine is mostly
// "count ticks exactly, then change a pin".

`default_nettype none   // safety: typos in wire names become errors

module blink #(
    parameter HALF_PERIOD = 10   // ticks between pin changes (you can change this)
) (
    input  wire clk,     // the clock: a steady tick, like a metronome
    input  wire rst_n,   // reset, active LOW: 0 = "go to a known start"
    output reg  pin      // the output pin we toggle
);

  // A 16-bit counter. "reg" = it remembers its value between ticks.
  reg [15:0] count;

  // Everything inside runs once on every rising edge of the clock.
  always @(posedge clk) begin
    if (!rst_n) begin
      // Reset: chips power up with random values, so force known ones.
      count <= 0;
      pin   <= 0;
    end else if (count == HALF_PERIOD - 1) begin
      // Counted enough ticks: flip the pin and start counting again.
      count <= 0;
      pin   <= ~pin;
    end else begin
      // Otherwise just count up by one.
      count <= count + 1;
    end
  end

endmodule
