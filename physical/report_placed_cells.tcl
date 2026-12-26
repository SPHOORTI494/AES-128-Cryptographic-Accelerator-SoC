read_db /work/physical/results/detailed_placement.odb

set block [ord::get_db_block]

array set cell_count {}
set total 0

set report_path "/work/physical/reports/placed_cells.rpt"
set fp [open $report_path "w"]

puts $fp "============================================"
puts $fp " AES-128 PLACED STANDARD CELL REPORT"
puts $fp "============================================"

puts $fp "\n===== ALL CELL INSTANCES ====="

foreach inst [$block getInsts] {
    set instance_name [$inst getName]
    set master_name [[$inst getMaster] getName]

    puts $fp [format "%-55s %s" $instance_name $master_name]

    incr cell_count($master_name)
    incr total
}

puts $fp "\n===== CELL MASTER SUMMARY ====="

foreach master_name [lsort [array names cell_count]] {
    puts $fp [format "%-45s %6d" \
        $master_name $cell_count($master_name)]
}

puts $fp "\n============================================"
puts $fp "Total instances: $total"
puts $fp "Unique cell masters: [array size cell_count]"
puts $fp "============================================"

close $fp

puts "\n===== PLACED CELL SUMMARY ====="

foreach master_name [lsort [array names cell_count]] {
    puts [format "%-45s %6d" \
        $master_name $cell_count($master_name)]
}

puts "\nTotal instances: $total"
puts "Unique cell masters: [array size cell_count]"
puts "\nFull report saved to: $report_path"
