###############################################################################
# Created by write_sdc
# Fri Dec 11 02:47:59 2026
###############################################################################
current_design alu
###############################################################################
# Timing Constraints
###############################################################################
create_clock -name core_clock -period 3000.0000 [get_ports {clk}]
set_propagated_clock [get_clocks {core_clock}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a[0]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a[10]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a[11]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a[1]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a[2]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a[3]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a[4]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a[5]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a[6]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a[7]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a[8]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a[9]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b[0]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b[10]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b[11]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b[1]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b[2]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b[3]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b[4]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b[5]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b[6]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b[7]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b[8]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b[9]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {rst}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {sel[0]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {sel[1]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {sel[2]}]
set_input_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {sel[3]}]
set_output_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {out[0]}]
set_output_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {out[10]}]
set_output_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {out[11]}]
set_output_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {out[1]}]
set_output_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {out[2]}]
set_output_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {out[3]}]
set_output_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {out[4]}]
set_output_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {out[5]}]
set_output_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {out[6]}]
set_output_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {out[7]}]
set_output_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {out[8]}]
set_output_delay 600.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {out[9]}]
###############################################################################
# Environment
###############################################################################
###############################################################################
# Design Rules
###############################################################################
