# Run with:  make        (from this folder)
SIM ?= icarus
FST ?= -fst
TOPLEVEL_LANG ?= verilog
VERILOG_SOURCES = $(PWD)/blink.v $(PWD)/tb.v
TOPLEVEL = tb
COCOTB_TEST_MODULES = test_blink
include $(shell cocotb-config --makefiles)/Makefile.sim
