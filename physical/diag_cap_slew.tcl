read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
read_db /work/physical/results/antenna_trial_filler.odb
read_sdc /work/constraints/aes_soc.sdc
source /sky130hd/setRC.tcl
read_guides /work/physical/results/antenna_trial_global_route.guide
set_propagated_clock [all_clocks]
estimate_parasitics -global_routing
report_units
set p [get_pins u_aes/fanout43/X]
puts "fanout43 cell: [get_property [get_cells -of_objects $p] ref_name]"
report_net -digits 4 [get_full_name [get_nets -of_objects $p]]
set f [open /work/physical/reports/cap_pins.txt r]
array set cnt {}
while {[gets $f line] >= 0} {
  if {[catch {
    set pp [get_pins $line]
    set rn [get_property [get_cells -of_objects $pp] ref_name]
    set n [expr {[llength [get_pins -of_objects [get_nets -of_objects $pp]]] - 1}]
    puts "CAP_DRV $line $rn loads=$n"
  } err]} { puts "SKIP $line $err" }
}
exit
