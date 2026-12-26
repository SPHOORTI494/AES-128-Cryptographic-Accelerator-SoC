read_db /work/physical/results/detailed_placement.odb

set block [ord::get_db_block]

foreach net_name {
    aes_busy
    u_aes/_0392_
    u_aes/_0396_
} {
    puts "\n========================================"
    puts "NET: $net_name"
    puts "========================================"

    set net [$block findNet $net_name]

    if {$net == "NULL"} {
        puts "Net not found"
        continue
    }

    puts "Net name: [$net getName]"
    puts "ITerms: [llength [$net getITerms]]"

    foreach iterm [$net getITerms] {
        set inst [$iterm getInst]
        puts "[$inst getName] / [$iterm getMTerm]"
    }
}
