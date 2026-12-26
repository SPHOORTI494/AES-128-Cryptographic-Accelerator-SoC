puts "===== LOAD SKY130HD LEFS ====="
read_lef /sky130hd/lef/sky130_fd_sc_hd.tlef
read_lef /sky130hd/lef/sky130_fd_sc_hd_merged.lef

puts "===== LOAD FINAL ROUTED DATABASE ====="
read_db /work/physical/results/antenna_trial_detailed_route.odb

puts "===== EXPORT FINAL GDS ====="
write_gds /work/physical/results/aes_soc_antenna_final.gds

puts "===== GDS EXPORT COMPLETED ====="
exit
