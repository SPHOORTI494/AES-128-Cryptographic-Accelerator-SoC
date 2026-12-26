read_lef /sky130hd/lef/sky130_fd_sc_hd.tlef
read_lef /sky130hd/lef/sky130_fd_sc_hd_merged.lef
read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
read_db /work/physical/results/antenna_trial_detailed_route.odb
read_sdc /work/constraints/aes_soc.sdc
set_propagated_clock [all_clocks]

read_spef /work/physical/results/aes_soc_extracted_rcx.spef

puts "\n===== PARASITIC ANNOTATION ====="
report_parasitic_annotation

puts "\n===== SETUP ====="
report_worst_slack -max
report_tns -max
puts "\n===== HOLD ====="
report_worst_slack -min
report_tns -min
report_checks -path_delay max -group_path_count 1 -digits 4

puts "\n===== POWER (SPEF parasitics) ====="
report_power
exit
