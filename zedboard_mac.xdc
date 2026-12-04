############################################################
# ZEDBOARD 4-BIT SIGNED MAC CONSTRAINTS
############################################################

############################################################
# CLOCK (Bank 13 - 3.3V fixed)
# ZedBoard 100 MHz PL oscillator (GCLK)
############################################################
set_property PACKAGE_PIN Y9 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]

create_clock -period 10.000 -name sys_clk [get_ports clk]

############################################################
# USER SWITCHES (Bank 35 - VADJ 1.8V default)
# sw[3:0] = Operand A, sw[7:4] = Operand B
############################################################
# A[0] / SW0
set_property PACKAGE_PIN F22 [get_ports {sw[0]}]
set_property IOSTANDARD LVCMOS18 [get_ports {sw[0]}]

# A[1] / SW1
set_property PACKAGE_PIN G22 [get_ports {sw[1]}]
set_property IOSTANDARD LVCMOS18 [get_ports {sw[1]}]

# A[2] / SW2
set_property PACKAGE_PIN H22 [get_ports {sw[2]}]
set_property IOSTANDARD LVCMOS18 [get_ports {sw[2]}]

# A[3] / SW3
set_property PACKAGE_PIN F21 [get_ports {sw[3]}]
set_property IOSTANDARD LVCMOS18 [get_ports {sw[3]}]

# B[0] / SW4
set_property PACKAGE_PIN H19 [get_ports {sw[4]}]
set_property IOSTANDARD LVCMOS18 [get_ports {sw[4]}]

# B[1] / SW5
set_property PACKAGE_PIN H18 [get_ports {sw[5]}]
set_property IOSTANDARD LVCMOS18 [get_ports {sw[5]}]

# B[2] / SW6
set_property PACKAGE_PIN H17 [get_ports {sw[6]}]
set_property IOSTANDARD LVCMOS18 [get_ports {sw[6]}]

# B[3] / SW7
set_property PACKAGE_PIN M15 [get_ports {sw[7]}]
set_property IOSTANDARD LVCMOS18 [get_ports {sw[7]}]

############################################################
# BUTTONS (Bank 34 - VADJ 1.8V default)
############################################################
# BTNC = RESET
set_property PACKAGE_PIN P16 [get_ports btn_reset]
set_property IOSTANDARD LVCMOS18 [get_ports btn_reset]

# BTNU = START
set_property PACKAGE_PIN T18 [get_ports btn_start]
set_property IOSTANDARD LVCMOS18 [get_ports btn_start]

############################################################
# USER LEDs (Bank 33 - 3.3V fixed)
############################################################
# LD0 = MAC result bit 0
set_property PACKAGE_PIN T22 [get_ports {led[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[0]}]

# LD1 = MAC result bit 1
set_property PACKAGE_PIN T21 [get_ports {led[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[1]}]

# LD2 = MAC result bit 2
set_property PACKAGE_PIN U22 [get_ports {led[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[2]}]

# LD3 = MAC result bit 3
set_property PACKAGE_PIN U21 [get_ports {led[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[3]}]

# LD4 = DONE (stretched)
set_property PACKAGE_PIN V22 [get_ports {led[4]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[4]}]

# LD5 = BUSY
set_property PACKAGE_PIN W22 [get_ports {led[5]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[5]}]

# LD6 = OVERFLOW
set_property PACKAGE_PIN U19 [get_ports {led[6]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[6]}]

# LD7 = unused
set_property PACKAGE_PIN U14 [get_ports {led[7]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[7]}]