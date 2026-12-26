puts "\n========================================"
puts " E1: DESIGN REPAIR EXPERIMENT"
puts "========================================"

puts "\n===== 1. LOAD LIBERTY ====="
read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

puts "\n===== 2. LOAD ORIGINAL PLACEMENT DATABASE ====="
read_db /work/physical/results/detailed_placement.odb

puts "\n===== 3. LOAD TIMING CONSTRAINTS ====="
read_sdc /work/constraints/aes_soc.sdc

puts "\n===== 4. ESTIMATE INITIAL PARASITICS ====="
set_wire_rc -signal -layer met2
set_wire_rc -clock -layer met5
estimate_parasitics -placement

puts "\n===== 5. SAVE PRE-REPAIR DATABASE ====="
write_db /work/physical/results/e1_pre_repair.odb

puts "\n===== 6. RUN DESIGN REPAIR ====="
repair_design -verbose

puts "\n===== 7. LEGALIZE MODIFIED PLACEMENT ====="
detailed_placement -incremental \
    -report_file_name /work/physical/reports/e1_legalization.rpt

puts "\n===== 8. RE-ESTIMATE PARASITICS ====="
estimate_parasitics -placement

puts "\n===== 9. POST-REPAIR SETUP TIMING ====="
report_checks -path_delay max -format full_clock_expanded -digits 4
report_worst_slack -max
report_tns

puts "\n===== 10. POST-REPAIR HOLD TIMING ====="
report_checks -path_delay min -format full_clock_expanded -digits 4
report_worst_slack -min

puts "\n===== 11. POST-REPAIR SLEW VIOLATIONS ====="
report_check_types -violators -max_slew -digits 4

puts "\n===== 12. POST-REPAIR CAPACITANCE VIOLATIONS ====="
report_check_types -violators -max_capacitance -digits 4

puts "\n===== 13. POST-REPAIR FANOUT VIOLATIONS ====="
report_check_types -violators -max_fanout -digits 4

puts "\n===== 14. SAVE REPAIRED DATABASE ====="
write_db /work/physical/results/e1_repaired.odb

puts "\n========================================"
puts " E1 DESIGN REPAIR COMPLETED"
puts "========================================"
