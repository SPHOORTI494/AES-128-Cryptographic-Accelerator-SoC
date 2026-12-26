file mkdir /work/physical/results
file mkdir /work/physical/logs

puts "\n===== STAGE 1: LOAD SKY130HD LIBERTY ====="
read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

puts "\n===== STAGE 2: LOAD ORIGINAL GLOBAL-ROUTE DATABASE ====="
read_db /work/physical/results/global_route.odb

puts "\n===== STAGE 3: VERIFY ORPHANED NET ====="
report_net u_tx/one_

puts "\n===== STAGE 4: DELETE ZERO-CONNECTIVITY NET ====="
delete_net u_tx/one_

puts "\n===== STAGE 5: VERIFY DELETION ====="
set remaining [get_nets -hierarchical u_tx/one_]

if {[llength $remaining] == 0} {
    puts "PASS: u_tx/one_ successfully removed."
} else {
    puts "FAIL: u_tx/one_ still exists."
    exit
}

puts "\n===== STAGE 6: SAVE REPAIRED DATABASE ====="
write_db /work/physical/results/global_route_orphan_removed.odb

puts "\n===== STAGE 7: EXPORT REPAIRED DEF ====="
write_def /work/physical/results/global_route_orphan_removed.def

puts "\n===== GLOBAL-ROUTE ORPHAN REPAIR COMPLETED ====="
