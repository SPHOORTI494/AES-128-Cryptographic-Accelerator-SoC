puts "\n===== 1. LOAD LIBERTY ====="
read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

puts "\n===== 2. LOAD GLOBAL-ROUTE DATABASE ====="
read_db /work/physical/results/antenna_trial_global_route.odb

puts "\n===== 3. LOAD AES SDC ====="
read_sdc /work/constraints/aes_soc.sdc

puts "\n===== 4. LOAD SKY130HD LAYER RC ====="
source /sky130hd/setRC.tcl

puts "\n===== 5. ENABLE PROPAGATED CLOCK ====="
set_propagated_clock [all_clocks]

puts "\n===== 6. ESTIMATE GLOBAL-ROUTE PARASITICS ====="
estimate_parasitics -global_routing

puts "\n===== 7. SETUP TIMING ====="
report_worst_slack -max
report_tns -max
report_checks -path_delay max -group_path_count 5 \
  -format full_clock_expanded -digits 4

puts "\n===== 8. HOLD TIMING ====="
report_worst_slack -min
report_tns -min
report_checks -path_delay min -group_path_count 5 \
  -format full_clock_expanded -digits 4

puts "\n===== GLOBAL-ROUTE ESTIMATED STA COMPLETED ====="
