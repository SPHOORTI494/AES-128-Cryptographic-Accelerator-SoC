read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
read_db /work/physical/results/e1_repaired.odb
read_sdc /work/constraints/aes_soc.sdc

set_wire_rc -signal -layer met2
set_wire_rc -clock -layer met5
estimate_parasitics -placement

puts "\n===== E1 CONTROL NET _0396_ ====="
report_net -digits 4 u_aes/_0396_

puts "\n===== E1 CONTROL NET _0392_ ====="
report_net -digits 4 u_aes/_0392_

puts "\n===== E1 NEW CRITICAL SETUP PATH ====="
report_checks -path_delay max -format full_clock_expanded -digits 4

puts "\n===== E1 INSPECTION COMPLETED ====="
