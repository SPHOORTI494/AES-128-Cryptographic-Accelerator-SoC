puts "\n===== LOAD SKY130HD TECHNOLOGY ====="
read_lef /sky130hd/lef/sky130_fd_sc_hd.tlef
read_lef /sky130hd/lef/sky130_fd_sc_hd_merged.lef
read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

puts "\n===== LOAD PRE-REPAIR CHECKPOINT ====="
read_db /work/physical/results/antenna_trial_precheck.odb

puts "\n===== INSERT ANTENNA DIODES ====="
repair_antennas sky130_fd_sc_hd__diode_2 -diode_only

puts "\n===== REAPPLY POWER CONNECTIONS ====="
add_global_connection -net {VDD} -inst_pattern {.*} -pin_pattern {VPWR}
add_global_connection -net {VDD} -inst_pattern {.*} -pin_pattern {VPB}
add_global_connection -net {VSS} -inst_pattern {.*} -pin_pattern {VGND}
add_global_connection -net {VSS} -inst_pattern {.*} -pin_pattern {VNB}
global_connect

puts "\n===== CHECK ANTENNA VIOLATIONS AFTER REPAIR ====="
check_antennas -report_file /work/physical/reports/antenna_trial_after.rpt

puts "\n===== SAVE REPAIRED DATABASE ====="
write_db /work/physical/results/antenna_trial_repaired.odb

puts "\n===== ANTENNA REPAIR TRIAL COMPLETED ====="
exit
