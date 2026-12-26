file mkdir /work/physical/reports
file mkdir /work/physical/logs

puts "\n===== STAGE 1: LOAD SKY130HD LIBERTY ====="
read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

puts "\n===== STAGE 2: LOAD GLOBAL-ROUTED DATABASE ====="
read_db /work/physical/results/global_route.odb

puts "\n===== STAGE 3: LOAD AES SDC ====="
read_sdc /work/constraints/aes_soc.sdc

puts "\n===== STAGE 4: LOAD SKY130HD RC SETTINGS ====="
source /sky130hd/setRC.tcl

puts "\n===== STAGE 5: ENABLE PROPAGATED CLOCKS ====="
set_propagated_clock [all_clocks]

puts "\n===== STAGE 6: ESTIMATE GLOBAL-ROUTING PARASITICS ====="
estimate_parasitics -global_routing

puts "\n===== STAGE 7: SETUP WNS ====="
report_worst_slack -max

puts "\n===== STAGE 8: SETUP TNS ====="
report_tns -max

puts "\n===== STAGE 9: HOLD WNS ====="
report_worst_slack -min

puts "\n===== STAGE 10: HOLD TNS ====="
report_tns -min

puts "\n===== STAGE 11: SETUP AND HOLD PATHS ====="
report_checks -path_delay max -group_path_count 5 -format full_clock_expanded
report_checks -path_delay min -group_path_count 5 -format full_clock_expanded

puts "\n===== POST-GLOBAL-ROUTE STA COMPLETED ====="
