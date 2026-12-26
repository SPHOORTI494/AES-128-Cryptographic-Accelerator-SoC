puts "\n===== LOADING DETAILED PLACEMENT DATABASE ====="
read_db /work/physical/results/detailed_placement.odb

puts "\n===== CHECKING PLACEMENT LEGALITY ====="

set result [check_placement -verbose]

puts "\n===== PLACEMENT CHECK RESULT ====="
puts "Return value: '$result'"

if {$result == 0} {
    puts "RESULT: PLACEMENT IS LEGAL"
} else {
    puts "RESULT: PLACEMENT HAS VIOLATIONS"
}

puts "\n===== CHECK COMPLETE ====="
