puts "\n===== LOAD SKY130HD TECHNOLOGY ====="
read_lef /sky130hd/lef/sky130_fd_sc_hd.tlef
read_lef /sky130hd/lef/sky130_fd_sc_hd_merged.lef
read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

puts "\n===== LOAD DETAILED ROUTE CHECKPOINT ====="
read_db /work/physical/results/detailed_route.odb

puts "\n===== CHECK DIODE LIBRARY CELL ====="
puts [get_lib_cells sky130_fd_sc_hd__tt_025C_1v80/sky130_fd_sc_hd__diode_2]

puts "\n===== CHECK ANTENNA REPAIR OPTIONS ====="
help repair_antennas

puts "\n===== PRECHECK COMPLETED ====="
exit
