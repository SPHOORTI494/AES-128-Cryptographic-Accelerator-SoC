puts "\n===== NET TYPE COMMAND AVAILABILITY ====="

foreach cmd {
    set_net_type
    set_net_signal_type
    set_signal_type
    set_db
    remove_net
    delete_net
} {
    puts "$cmd : [info commands $cmd]"
}

puts "\n===== RELATED COMMANDS ====="
foreach cmd [lsort [info commands *net*]] {
    puts $cmd
}
