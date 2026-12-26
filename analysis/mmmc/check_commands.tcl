foreach cmd {
    define_corners
    read_liberty
    read_db
    read_spef
    read_sdc
    report_checks
    report_worst_slack
    current_corner
    set_timing_derate
} {
    puts "\n========================================"
    puts "COMMAND: $cmd"
    puts "========================================"
    if {[catch {help $cmd} result]} {
        puts "HELP RESULT: $result"
    } else {
        puts $result
    }
}
exit
