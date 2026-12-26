puts "\n===== LOAD LIBERTY ====="
read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

puts "\n===== LOAD FINAL DETAILED-ROUTE DATABASE ====="
read_db /work/physical/results/antenna_trial_detailed_route.odb

puts "\n===== CHECK PLACEMENT ====="
check_placement -verbose

puts "\n===== CHECK VDD POWER GRID ====="
check_power_grid -net VDD

puts "\n===== CHECK VSS POWER GRID ====="
check_power_grid -net VSS

puts "\n===== CHECK ANTENNA VIOLATIONS ====="
check_antennas \
  -report_file /work/physical/reports/antenna_final_verify.rpt

puts "\n===== FINAL VERIFICATION COMPLETED ====="
exit
