read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

read_db /work/physical/results/detailed_placement.odb

read_sdc /work/constraints/aes_soc.sdc

set_wire_rc -signal -layer met2
set_wire_rc -clock -layer met5

estimate_parasitics -placement

puts "\n===== TOP 10 SETUP PATHS ====="

report_checks \
  -path_delay max \
  -format full_clock_expanded \
  -group_path_count 10 \
  -fields {slew cap input_pin net fanout} \
  -digits 4

puts "\n===== SETUP WNS AND TNS ====="

report_worst_slack -max
report_tns
