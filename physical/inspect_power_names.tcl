read_lef /sky130hd/lef/sky130_fd_sc_hd.tlef
read_lef /sky130hd/lef/sky130_fd_sc_hd_merged.lef
read_db /work/physical/results/antenna_trial_detailed_route.odb

puts "VDD name: [get_name [get_nets VDD]]"
puts "VSS name: [get_name [get_nets VSS]]"
