############################################################
# MAC_UNIT as TOP MODULE  -  timing constraints for
# Fmax / power analysis (no board pins)
############################################################
#
# Use this file INSTEAD of zedboard_mac.xdc (disable that one
# while MAC_UNIT is the top). Do not keep two create_clock
# lines for clk in the same active constraint set.
############################################################

# 100 MHz clock (change the period to 5.000 etc. when searching for Fmax)
create_clock -period 10.000 -name clk [get_ports clk]

# Inputs arrive and outputs are captured relative to clk
set_input_delay  -clock clk 0 [get_ports {a[*] b[*] start rst}]
set_output_delay -clock clk 0 [get_ports {z[*] overflow busy done}]
