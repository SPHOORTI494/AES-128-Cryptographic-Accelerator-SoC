read_db /work/physical/results/pdn_manual.odb

set block [ord::get_db_block]
set die [$block getDieArea]
set core [$block getCoreArea]
set dbu [$block getDbUnitsPerMicron]

puts "\n===== DATABASE UNITS ====="
puts "DBU per micron: $dbu"

puts "\n===== DIE DIMENSIONS ====="
puts [format "Width: %.4f um" [expr {double([$die xMax]-[$die xMin])/$dbu}]]
puts [format "Height: %.4f um" [expr {double([$die yMax]-[$die yMin])/$dbu}]]

puts "\n===== CORE DIMENSIONS ====="
puts [format "Width: %.4f um" [expr {double([$core xMax]-[$core xMin])/$dbu}]]
puts [format "Height: %.4f um" [expr {double([$core yMax]-[$core yMin])/$dbu}]]

puts "\n===== CORE MARGINS ====="
puts [format "Left: %.4f um" [expr {double([$core xMin]-[$die xMin])/$dbu}]]
puts [format "Right: %.4f um" [expr {double([$die xMax]-[$core xMax])/$dbu}]]
puts [format "Bottom: %.4f um" [expr {double([$core yMin]-[$die yMin])/$dbu}]]
puts [format "Top: %.4f um" [expr {double([$die yMax]-[$core yMax])/$dbu}]]

puts "\n===== INSPECTION COMPLETED ====="
