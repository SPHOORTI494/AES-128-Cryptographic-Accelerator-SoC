# ==================================================
# AES-128 SoC: Corrected Explicit I/O Placement
# Technology: Sky130HD
# ==================================================

read_db /work/physical/results/floorplan.odb
source /sky130hd/make_tracks.tcl

puts "\n======================================"
puts "AES-128 CORRECTED I/O PLACEMENT"
puts "======================================"

# BOTTOM: met2
puts "\nBOTTOM EDGE: met2"
place_pin -pin_name {clk}   -layer met2 -location {160 0} -force_to_die_boundary
place_pin -pin_name {rst_n} -layer met2 -location {320 0} -force_to_die_boundary

# LEFT: met3
puts "\nLEFT EDGE: met3"
place_pin -pin_name {uart_rx_pin} -layer met3 -location {0 240} -force_to_die_boundary

# RIGHT: met3
puts "\nRIGHT EDGE: met3"
place_pin -pin_name {uart_tx_pin} -layer met3 -location {480.2 240} -force_to_die_boundary

# TOP: met2
puts "\nTOP EDGE: met2"
place_pin -pin_name {led_busy}    -layer met2 -location {60 480.2}  -force_to_die_boundary
place_pin -pin_name {led_done}    -layer met2 -location {96 480.2}  -force_to_die_boundary
place_pin -pin_name {led_error}   -layer met2 -location {132 480.2} -force_to_die_boundary
place_pin -pin_name {led_data[0]} -layer met2 -location {168 480.2} -force_to_die_boundary
place_pin -pin_name {led_data[1]} -layer met2 -location {204 480.2} -force_to_die_boundary
place_pin -pin_name {led_data[2]} -layer met2 -location {240 480.2} -force_to_die_boundary
place_pin -pin_name {led_data[3]} -layer met2 -location {276 480.2} -force_to_die_boundary
place_pin -pin_name {led_data[4]} -layer met2 -location {312 480.2} -force_to_die_boundary
place_pin -pin_name {led_data[5]} -layer met2 -location {348 480.2} -force_to_die_boundary
place_pin -pin_name {led_data[6]} -layer met2 -location {384 480.2} -force_to_die_boundary
place_pin -pin_name {led_data[7]} -layer met2 -location {420 480.2} -force_to_die_boundary

# Save corrected placement separately
write_def /work/physical/results/io_placement_manual.def
write_db /work/physical/results/io_placement_manual.odb
write_pin_placement /work/physical/results/io_pin_placement_manual.tcl

puts "\n======================================"
puts "CORRECTED I/O PLACEMENT FINISHED"
puts "Expected total pins: 15"
puts "Bottom: 2 | Left: 1 | Right: 1 | Top: 11"
puts "Bottom/Top layer: met2"
puts "Left/Right layer: met3"
puts "======================================"
