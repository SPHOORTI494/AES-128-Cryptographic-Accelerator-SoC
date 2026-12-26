read_lef /sky130hd/lef/sky130_fd_sc_hd.tlef
read_lef /sky130hd/lef/sky130_fd_sc_hd_merged.lef

read_db /work/physical/results/antenna_trial_detailed_route.odb

# Reapply Sky130HD power-pin connections.
add_global_connection -net VDD -inst_pattern {.*} -pin_pattern {^VDD$} -power
add_global_connection -net VDD -inst_pattern {.*} -pin_pattern {^VDDPE$}
add_global_connection -net VDD -inst_pattern {.*} -pin_pattern {^VDDCE$}
add_global_connection -net VDD -inst_pattern {.*} -pin_pattern {VPWR}
add_global_connection -net VDD -inst_pattern {.*} -pin_pattern {VPB}

add_global_connection -net VSS -inst_pattern {.*} -pin_pattern {^VSS$} -ground
add_global_connection -net VSS -inst_pattern {.*} -pin_pattern {^VSSE$}
add_global_connection -net VSS -inst_pattern {.*} -pin_pattern {VGND}
add_global_connection -net VSS -inst_pattern {.*} -pin_pattern {VNB}

global_connect

puts "===== INSERTING STANDARD-CELL FILLERS ====="

filler_placement {
  sky130_fd_sc_hd__fill_1
  sky130_fd_sc_hd__fill_2
  sky130_fd_sc_hd__fill_4
  sky130_fd_sc_hd__fill_8
}

# Connect the newly inserted filler power pins.
global_connect

puts "===== PLACEMENT CHECK ====="
check_placement -verbose

puts "===== POWER GRID CHECK ====="
check_power_grid -net VDD
check_power_grid -net VSS

puts "===== SAVING SEPARATE FILLER CHECKPOINT ====="
write_db /work/physical/results/antenna_trial_filler.odb

puts "===== FILLER TRIAL COMPLETE ====="
