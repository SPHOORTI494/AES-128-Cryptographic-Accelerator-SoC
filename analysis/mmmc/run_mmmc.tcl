# ============================================================
# AES-128 MMMC timing analysis - SKY130HD
# ORFS final implementation
# ============================================================

# ---- File paths ----
set base "/work/AES_RTL2GDS"
set results "$base/orfs_auto/work/results/sky130hd/aes_soc_orfs_auto/base"

set odb "$results/6_final.odb"
set spef "$results/6_final.spef"
set sdc "$results/6_final.sdc"

set lib_tt "$base/../" 
set lib_dir "$base/analysis/mmmc/lib"

set tt_lib "/OpenROAD-flow-scripts/flow/platforms/sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib"
set ff_lib "$lib_dir/sky130_fd_sc_hd__ff_n40C_1v95.lib"
set ss_lib "$lib_dir/sky130_fd_sc_hd__ss_n40C_1v40.lib"

# ---- Load final physical database ----
puts "\n========== LOAD FINAL ODB =========="
read_db $odb

# ---- Load timing libraries ----
puts "\n========== LOAD LIBERTY LIBRARIES =========="
read_liberty $tt_lib
read_liberty $ff_lib
read_liberty $ss_lib

# ---- Load extracted parasitics ----
# Same extracted SPEF is used for all three initial PVT scenes.
puts "\n========== LOAD SPEF =========="
read_spef -name rc_typ $spef

# ---- Create functional timing mode ----
puts "\n========== LOAD SDC MODE =========="
read_sdc -mode func $sdc

# ---- Define PVT scenes ----
puts "\n========== DEFINE MMMC SCENES =========="

define_scene scene_tt \
    -mode func \
    -liberty $tt_lib \
    -spef rc_typ

define_scene scene_ff \
    -mode func \
    -liberty $ff_lib \
    -spef rc_typ

define_scene scene_ss \
    -mode func \
    -liberty $ss_lib \
    -spef rc_typ

# ---- Check defined scenes ----
puts "\n========== DEFINED SCENES =========="
puts [get_scenes]

# ---- Timing reports per scene ----
foreach scene {scene_tt scene_ff scene_ss} {

    puts "\n"
    puts "############################################################"
    puts "TIMING ANALYSIS: $scene"
    puts "############################################################"

    puts "\n---------- SETUP PATHS: $scene ----------"
    report_checks \
        -scenes $scene \
        -path_delay max \
        -group_path_count 5 \
        -format full_clock_expanded \
        -digits 4

    puts "\n---------- HOLD PATHS: $scene ----------"
    report_checks \
        -scenes $scene \
        -path_delay min \
        -group_path_count 5 \
        -format full_clock_expanded \
        -digits 4
}

# ---- Overall slack summaries ----
puts "\n========== WORST SLACK SUMMARY =========="
puts "\nSetup (maximum delay):"
report_worst_slack -max -digits 4
report_tns -max -digits 4
report_wns -max -digits 4

puts "\nHold (minimum delay):"
report_worst_slack -min -digits 4
report_tns -min -digits 4
report_wns -min -digits 4

puts "\n========== MMMC ANALYSIS COMPLETE =========="

exit
