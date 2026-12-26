puts "\n===== E1 PLACEMENT LEGALITY CHECK ====="

read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

read_db /work/physical/results/e1_repaired.odb

puts "\n===== RUNNING CHECK_PLACEMENT ====="
check_placement -verbose

puts "\n===== E1 PLACEMENT CHECK COMPLETED ====="
