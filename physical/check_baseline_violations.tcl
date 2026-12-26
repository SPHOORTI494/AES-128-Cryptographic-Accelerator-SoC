puts "\n========================================"
puts " E0: BASELINE DESIGN-RULE CHECK"
puts "========================================"

puts "\n===== 1. LOAD LIBERTY ====="
read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

puts "\n===== 2. LOAD DETAILED PLACEMENT DATABASE ====="
read_db /work/physical/results/detailed_placement.odb

puts "\n===== 3. LOAD TIMING CONSTRAINTS ====="
read_sdc /work/constraints/aes_soc.sdc

puts "\n===== 4. ESTIMATE PLACEMENT PARASITICS ====="
set_wire_rc -signal -layer met2
set_wire_rc -clock -layer met5
estimate_parasitics -placement

puts "\n===== 5. SETUP TIMING ====="
report_checks -path_delay max -format full_clock_expanded -digits 4
report_worst_slack -max
report_tns

puts "\n===== 6. HOLD TIMING ====="
report_checks -path_delay min -format full_clock_expanded -digits 4
report_worst_slack -min

puts "\n===== 7. ALL TIMING AND DESIGN-RULE VIOLATIONS ====="
report_check_types -violators -verbose -digits 4

puts "\n===== 8. MAX SLEW VIOLATIONS ====="
report_check_types -violators -max_slew -digits 4

puts "\n===== 9. MAX FANOUT VIOLATIONS ====="
report_check_types -violators -max_fanout -digits 4

puts "\n===== 10. MAX CAPACITANCE VIOLATIONS ====="
report_check_types -violators -max_capacitance -digits 4

puts "\n===== 11. HIGH-FANOUT CONTROL NET: _0396_ ====="
report_net -digits 4 u_aes/_0396_

puts "\n===== 12. HIGH-FANOUT CONTROL NET: _0392_ ====="
report_net -digits 4 u_aes/_0392_

puts "\n========================================"
puts " E0 BASELINE CHECK COMPLETED"
puts "========================================"
