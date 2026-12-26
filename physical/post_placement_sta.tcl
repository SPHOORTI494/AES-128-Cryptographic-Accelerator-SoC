# AES-128 POST-PLACEMENT STATIC TIMING ANALYSIS
# Input: Detailed placement database

puts "\n========================================"
puts " AES-128 POST-PLACEMENT STA"
puts "========================================"

puts "\n===== STAGE 1: LOAD TIMING LIBRARY ====="
read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

puts "\n===== STAGE 2: LOAD DETAILED PLACEMENT ====="
read_db /work/physical/results/detailed_placement.odb

puts "\n===== STAGE 3: LOAD TIMING CONSTRAINTS ====="
read_sdc /work/constraints/aes_soc.sdc

puts "\n===== STAGE 4: SET WIRE RC ====="
set_wire_rc -signal -layer met2
set_wire_rc -clock -layer met5

puts "\n===== STAGE 5: ESTIMATE PLACEMENT PARASITICS ====="
estimate_parasitics -placement

puts "\n===== STAGE 6: SETUP TIMING ANALYSIS ====="
report_checks -path_delay max -format full_clock_expanded -digits 4

puts "\n===== STAGE 7: HOLD TIMING ANALYSIS ====="
report_checks -path_delay min -format full_clock_expanded -digits 4

puts "\n===== STAGE 8: WORST SETUP SLACK ====="
report_worst_slack -max

puts "\n===== STAGE 9: WORST HOLD SLACK ====="
report_worst_slack -min

puts "\n===== STAGE 10: TOTAL NEGATIVE SLACK ====="
report_tns

puts "\n========================================"
puts " POST-PLACEMENT STA COMPLETED"
puts "========================================"
