create_clock -name clk -period 20.000 [get_ports clk]
derive_clock_uncertainty
set_input_delay -clock clk -max 2.0 [get_ports {rst commit deposit amount[*]}]
set_input_delay -clock clk -min 0.0 [get_ports {rst commit deposit amount[*]}]
set_output_delay -clock clk -max 2.0 [get_ports {accept balance[*]}]
set_output_delay -clock clk -min 0.0 [get_ports {accept balance[*]}]
