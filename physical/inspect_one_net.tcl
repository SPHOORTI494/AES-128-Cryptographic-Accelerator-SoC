read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
read_db /work/physical/results/floorplan.odb

puts "\n===== NET CONNECTIVITY ====="
report_net u_tx/one_

puts "\n===== PROPERTY COMMAND HELP ====="
help get_property

puts "\n===== PROPERTY SET COMMAND HELP ====="
help set_property

puts "\n===== NET INSPECTION COMPLETED ====="
