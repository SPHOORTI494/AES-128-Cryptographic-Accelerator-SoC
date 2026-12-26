puts "\n===== LOAD TECH + LIBERTY ====="
read_lef /sky130hd/lef/sky130_fd_sc_hd.tlef
read_lef /sky130hd/lef/sky130_fd_sc_hd_merged.lef
read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

puts "\n===== LOAD DETAILED-ROUTE DB (read-only use) ====="
read_db /work/physical/results/antenna_trial_detailed_route.odb
read_sdc /work/constraints/aes_soc.sdc
set_propagated_clock [all_clocks]

puts "\n===== OPENRCX EXTRACTION WITH SKY130 MODEL ====="
# No -lef_rc: the model file supplies the R/C data.
extract_parasitics -ext_model_file /OpenROAD-flow-scripts/flow/platforms/sky130hs/rcx_patterns.rules

puts "\n===== WRITE SPEF (new file) ====="
write_spef /work/physical/results/aes_soc_extracted_rcx.spef

puts "\n===== EXTRACTION SCRIPT DONE ====="
exit
