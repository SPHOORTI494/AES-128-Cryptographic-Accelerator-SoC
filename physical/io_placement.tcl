# Load the completed floorplan database
read_db /work/physical/results/floorplan.odb

puts "\n========================================"
puts "AES-128 I/O PIN PLACEMENT"
puts "========================================"

# Create routing tracks for the technology
source /sky130hd/make_tracks.tcl

puts "\nPin layer assignment:"
puts "  Horizontal edges: met3"
puts "  Vertical edges:   met2"

# Place all top-level I/O pins
place_pins -hor_layers met3 -ver_layers met2

# Save placement results
write_def /work/physical/results/io_placement.def
write_db /work/physical/results/io_placement.odb
write_pin_placement /work/physical/results/io_pin_placement.tcl

puts "\n========================================"
puts "I/O PIN PLACEMENT COMPLETED"
puts "DEF: /work/physical/results/io_placement.def"
puts "ODB: /work/physical/results/io_placement.odb"
puts "Pin constraints: /work/physical/results/io_pin_placement.tcl"
puts "========================================"
