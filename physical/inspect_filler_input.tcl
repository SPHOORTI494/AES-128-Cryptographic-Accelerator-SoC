read_lef /sky130hd/lef/sky130_fd_sc_hd.tlef
read_lef /sky130hd/lef/sky130_fd_sc_hd_merged.lef

read_db /work/physical/results/antenna_trial_detailed_route.odb

puts "===== POWER NETS ====="
puts "VDD: [get_nets VDD]"
puts "VSS: [get_nets VSS]"

puts "===== PLACEMENT CHECK ====="
check_placement -verbose

puts "===== INSPECTION COMPLETE ====="
