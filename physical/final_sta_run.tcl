puts "===== AES SOC FINAL POST-ROUTE STA ====="

read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
read_db /work/physical/results/antenna_trial_filler.odb
read_sdc /work/constraints/aes_soc.sdc

source /sky130hd/setRC.tcl
read_guides /work/physical/results/antenna_trial_global_route.guide

set_propagated_clock [all_clocks]
estimate_parasitics -global_routing

puts "===== SETUP WNS ====="
report_worst_slack -max

puts "===== SETUP TNS ====="
report_tns -max

puts "===== HOLD WNS ====="
report_worst_slack -min

puts "===== HOLD TNS ====="
report_tns -min

puts "===== SETUP PATHS ====="
report_checks -path_delay max -group_path_count 10 \
    -format full_clock_expanded -digits 4

puts "===== HOLD PATHS ====="
report_checks -path_delay min -group_path_count 10 \
    -format full_clock_expanded -digits 4

puts "===== ELECTRICAL CHECKS ====="
report_check_types -violators -max_slew -digits 4
report_check_types -violators -max_capacitance -digits 4
report_check_types -violators -max_fanout -digits 4

puts "===== STA COMPLETED ====="
exit
