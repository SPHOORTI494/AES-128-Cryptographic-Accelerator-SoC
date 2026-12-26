read_lef /sky130hd/lef/sky130_fd_sc_hd.tlef
read_lef /sky130hd/lef/sky130_fd_sc_hd_merged.lef

puts "=================================="
puts "SKY130HD ROUTING LAYER CHECK"
puts "=================================="

foreach layer {li1 met1 met2 met3 met4 met5} {
    set obj [ord::get_db_tech]
    set layer_obj [$obj findLayer $layer]

    if {$layer_obj != "NULL"} {
        puts "FOUND: $layer"
    } else {
        puts "NOT FOUND: $layer"
    }
}

puts "=================================="
