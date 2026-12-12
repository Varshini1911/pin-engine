// Test bench wrapper: just plugs the blinker in so Python (cocotb) can poke it.
`default_nettype none
`timescale 1ns / 1ps
module tb ();
  initial begin
    $dumpfile("tb.fst");   // record every signal so you can view waveforms
    $dumpvars(0, tb);
  end
  reg  clk;
  reg  rst_n;
  wire pin;
  blink #(.HALF_PERIOD(10)) dut (.clk(clk), .rst_n(rst_n), .pin(pin));
endmodule
