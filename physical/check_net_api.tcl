puts "\n===== AVAILABLE DATABASE COMMANDS ====="
foreach cmd {get_property get_db dbGet report_net get_nets} {
    puts "$cmd : [info commands $cmd]"
}

puts "\n===== REPORT_NET HELP ====="
help report_net
