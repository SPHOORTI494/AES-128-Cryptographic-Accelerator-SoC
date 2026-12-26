puts "===== AES SOC VECTORLESS POWER ESTIMATION ====="

# Load the Sky130 typical-corner library
read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

# Load the final physical design
read_db /work/physical/results/antenna_trial_filler.odb

# Load timing constraints and RC technology
read_sdc /work/constraints/aes_soc.sdc
source /sky130hd/setRC.tcl

# Use global-route parasitic estimates
read_guides /work/physical/results/antenna_trial_global_route.guide
set_propagated_clock [all_clocks]
estimate_parasitics -global_routing

# Vectorless activity assumption:
# 0.1 transitions per clock cycle, 50% duty cycle
set_power_activity -global -activity 0.1 -duty 0.5

puts "===== POWER SUMMARY ====="
report_power -digits 6


puts "===== POWER ESTIMATION COMPLETED ====="
exit
