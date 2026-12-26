read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
read_db /work/physical/results/floorplan.odb

puts "\n===== BEFORE DELETION ====="
report_net u_tx/one_

puts "\n===== DELETE ORPHANED NET ====="
delete_net u_tx/one_

puts "\n===== VERIFY DELETION ====="
set remaining [get_nets -hierarchical u_tx/one_]
puts "Remaining matching nets: $remaining"

if {[llength $remaining] == 0} {
    puts "PASS: Orphaned net successfully deleted."
} else {
    puts "FAIL: Net still exists."
    exit
}

puts "\n===== SAVE TEST DATABASE ====="
write_db /work/physical/results/floorplan_orphan_test.odb
write_def /work/physical/results/floorplan_orphan_test.def

puts "\n===== TEST COMPLETED ====="
