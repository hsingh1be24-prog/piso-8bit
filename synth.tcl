read_verilog piso_8bit.v
synth_design -top piso_8bit -part xc7s50csga324-1 -mode out_of_context
report_utilization -file utilization.rpt
