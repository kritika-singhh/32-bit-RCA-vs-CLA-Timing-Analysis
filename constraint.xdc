# ============================================================
# 32-bit Adder Timing Constraints
# ============================================================

# Output load
set_load 5.000 [all_outputs]

# Virtual clock
# 10 ns period = 100 MHz
create_clock -name virtual_clk -period 10.000

# Input arrival times
set_input_delay 0.000 -clock virtual_clk [get_ports A]
set_input_delay 0.000 -clock virtual_clk [get_ports B]
set_input_delay 0.000 -clock virtual_clk [get_ports Cin]

# Output delays
set_output_delay 0.000 -clock virtual_clk [get_ports Sum]
set_output_delay 0.000 -clock virtual_clk [get_ports Cout]