# 8-bit parallel-in serial-out shift register

This Verilog design loads a byte and shifts it out MSB first. Both outputs
are registered. Connect qh to the serial receiver and qh_n to a receiver
that needs the inverted bit. Load a byte before sampling either output.

| Rising edge | load_n | qh after the edge | Shift register action |
|---|---|---|---|
| Load | 0 | parallel_in[7] | Capture all eight bits |
| Shift 1 | 1 | Original bit 7 | Shift left, insert serial_in at bit 0 |
| Shifts 2 to 8 | 1 | Original bits 6 to 0 | Continue shifting |
| Shift 9 | 1 | Bit received on shift 1 | Continue shifting |

The load edge previews the MSB. Sample the eight **shift** edges for a full byte.
For 0xA5 the receiver reads 1, 0, 1, 0, 0, 1, 0, 1.
A low load_n takes priority on any rising edge.

## Verification

The SystemVerilog testbench loads each of the 256 bytes. It checks the load
preview, shifts out the byte while shifting in its complement, then reads back
that complement. Both outputs are checked after each of 4,352 rising edges.

## Synthesis

Vivado 2022.2 out-of-context synthesis for xc7s50csga324-1 used 5 slice LUTs
and 10 registers (8 storage bits and 2 output bits) before placement and routing.

## Run from the repository root

With Icarus Verilog installed, run the commands below. A successful run
prints PASS. The first mismatch stops the simulation.

~~~sh
iverilog -g2012 -s tb_piso -o sim.vvp piso_8bit.v tb_piso.sv
vvp sim.vvp
~~~

To reproduce the resource report from a Vivado command prompt, run

~~~sh
vivado -mode batch -source synth.tcl
~~~

Open utilization.rpt to inspect the device resource counts.
