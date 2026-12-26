puts "\n===== LOAD SKY130HD TECHNOLOGY ====="
read_lef /sky130hd/lef/sky130_fd_sc_hd.tlef
read_lef /sky130hd/lef/sky130_fd_sc_hd_merged.lef
read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

puts "\n===== LOAD REPAIRED DATABASE ====="
read_db /work/physical/results/antenna_trial_repaired.odb

puts "\n===== CHECK PLACEMENT ====="
check_placement -verbose

puts "\n===== CHECK AVAILABLE POWER GRID COMMAND ====="
help check_power_grid

puts "\n===== EXPORT REPAIRED DEF ====="
write_def /work/physical/results/antenna_trial_repaired.def

puts "\n===== INSPECTION COMPLETED ====="
exit
