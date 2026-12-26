puts "\n===== LOAD SKY130HD TECHNOLOGY ====="
read_lef /sky130hd/lef/sky130_fd_sc_hd.tlef
read_lef /sky130hd/lef/sky130_fd_sc_hd_merged.lef
read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

puts "\n===== LOAD DETAILED ROUTE CHECKPOINT ====="
read_db /work/physical/results/detailed_route.odb

puts "\n===== APPLY EXISTING POWER CONNECTION RULES ====="
add_global_connection -net {VDD} -inst_pattern {.*} -pin_pattern {^VDD$} -power
add_global_connection -net {VDD} -inst_pattern {.*} -pin_pattern {^VDDPE$}
add_global_connection -net {VDD} -inst_pattern {.*} -pin_pattern {^VDDCE$}
add_global_connection -net {VDD} -inst_pattern {.*} -pin_pattern {VPWR}
add_global_connection -net {VDD} -inst_pattern {.*} -pin_pattern {VPB}

add_global_connection -net {VSS} -inst_pattern {.*} -pin_pattern {^VSS$} -ground
add_global_connection -net {VSS} -inst_pattern {.*} -pin_pattern {^VSSE$}
add_global_connection -net {VSS} -inst_pattern {.*} -pin_pattern {VGND}
add_global_connection -net {VSS} -inst_pattern {.*} -pin_pattern {VNB}

global_connect

puts "\n===== BASELINE ANTENNA CHECK ====="
check_antennas -report_file /work/physical/reports/antenna_trial_before.rpt

puts "\n===== SAVE SEPARATE PRE-REPAIR CHECKPOINT ====="
write_db /work/physical/results/antenna_trial_precheck.odb

puts "\n===== TRIAL SETUP COMPLETED ====="
exit
