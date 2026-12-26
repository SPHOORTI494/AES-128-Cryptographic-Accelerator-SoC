# AES-128 PDN generation with outer power ring

read_db /work/physical/results/tapcell_manual.odb

# Load technology LEFs
read_lef /sky130hd/lef/sky130_fd_sc_hd.tlef
read_lef /sky130hd/lef/sky130_fd_sc_hd_merged.lef

# Load custom PDN configuration
source /work/physical/pdn_ring_config.tcl

puts "\n===== GENERATING AES POWER RING AND MESH ====="
pdngen

# Save new database and DEF
write_def /work/physical/results/pdn_ring_manual.def
write_db /work/physical/results/pdn_ring_manual.odb

puts "\n===== PDN RING GENERATION COMPLETED ====="
