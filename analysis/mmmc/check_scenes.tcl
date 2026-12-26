foreach cmd {
    define_scene
    define_mode
    define_corners
    current_scene
    current_mode
    report_checks
    report_worst_slack
    report_tns
    report_wns
} {
    puts "\n========================================"
    puts "COMMAND: $cmd"
    puts "========================================"
    if {[catch {help $cmd} result]} {
        puts $result
    } else {
        puts $result
    }
}
exit
