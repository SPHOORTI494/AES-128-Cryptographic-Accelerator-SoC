# AES-128 Manual Standard Cell Placement Flow
# Input: PDN ring and mesh database

puts "\n========================================"
puts " AES-128 STANDARD CELL PLACEMENT"
puts "========================================"

puts "\n===== STAGE 1: LOAD TIMING LIBRARY ====="
read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

puts "\n===== STAGE 2: LOAD PDN DATABASE ====="
read_db /work/physical/results/pdn_ring_manual.odb

puts "\n===== STAGE 3: LOAD TIMING CONSTRAINTS ====="
read_sdc /work/constraints/aes_soc.sdc

puts "\n===== STAGE 4: GLOBAL PLACEMENT ====="
global_placement

write_def /work/physical/results/global_placement.def
write_db /work/physical/results/global_placement.odb

puts "\n===== STAGE 5: DETAILED PLACEMENT ====="
detailed_placement

puts "\n===== STAGE 6: PLACEMENT LEGALITY CHECK ====="
check_placement -verbose

puts "\n===== STAGE 7: SAVE FINAL PLACEMENT ====="
write_def /work/physical/results/detailed_placement.def
write_db /work/physical/results/detailed_placement.odb

puts "\n========================================"
puts " PLACEMENT FLOW COMPLETED"
puts "========================================"
