puts "\n========================================"
puts " E1: INDEPENDENT POST-REPAIR STA"
puts "========================================"

puts "\n===== 1. LOAD LIBERTY ====="
read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

puts "\n===== 2. LOAD REPAIRED DATABASE ====="
read_db /work/physical/results/e1_repaired.odb

puts "\n===== 3. LOAD SDC ====="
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

puts "\n===== 7. ELECTRICAL VIOLATIONS ====="
report_check_types -violators -max_slew -digits 4
report_check_types -violators -max_capacitance -digits 4
report_check_types -violators -max_fanout -digits 4

puts "\n========================================"
puts " INDEPENDENT E1 STA COMPLETED"
puts "========================================"
