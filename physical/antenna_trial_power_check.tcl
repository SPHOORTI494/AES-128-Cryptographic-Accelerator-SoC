read_lef /sky130hd/lef/sky130_fd_sc_hd.tlef
read_lef /sky130hd/lef/sky130_fd_sc_hd_merged.lef
read_db /work/physical/results/antenna_trial_repaired.odb

puts "\n===== CHECK VDD POWER GRID ====="
check_power_grid -net VDD

puts "\n===== CHECK VSS POWER GRID ====="
check_power_grid -net VSS

puts "\n===== POWER GRID CHECK COMPLETED ====="
exit
