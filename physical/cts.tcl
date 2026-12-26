puts "\n===== STAGE 1: LOAD SKY130HD LIBERTY ====="
read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

puts "\n===== STAGE 2: LOAD VERIFIED E1 DATABASE ====="
read_db /work/physical/results/e1_repaired.odb

puts "\n===== STAGE 3: LOAD AES SDC ====="
read_sdc /work/constraints/aes_soc.sdc

puts "\n===== STAGE 4: LOAD SKY130HD RC SETTINGS ====="
source /sky130hd/setRC.tcl

puts "\n===== STAGE 5: REPAIR CLOCK INVERTERS ====="
repair_clock_inverters

puts "\n===== STAGE 6: RUN CLOCK TREE SYNTHESIS ====="
clock_tree_synthesis \
    -buf_list {
        sky130_fd_sc_hd__clkbuf_1
        sky130_fd_sc_hd__clkbuf_2
        sky130_fd_sc_hd__clkbuf_4
        sky130_fd_sc_hd__clkbuf_8
        sky130_fd_sc_hd__clkbuf_16
    } \
    -root_buf sky130_fd_sc_hd__clkbuf_16 \
    -repair_clock_nets

puts "\n===== STAGE 7: LEGALIZE CTS INSERTED CELLS ====="
detailed_placement

puts "\n===== STAGE 8: CHECK PLACEMENT LEGALITY ====="
check_placement -verbose

puts "\n===== STAGE 9: SET PROPAGATED CLOCKS ====="
set_propagated_clock [all_clocks]

puts "\n===== STAGE 10: ESTIMATE PLACEMENT PARASITICS ====="
estimate_parasitics -placement

puts "\n===== STAGE 11: SAVE CTS DATABASE ====="
write_db /work/physical/results/cts.odb
write_def /work/physical/results/cts.def

puts "\n===== STAGE 12: GENERATE CTS REPORT ====="
report_cts -out_file /work/physical/reports/cts_summary.rpt

puts "\n===== STAGE 13: REPORT CLOCK SKEW ====="
report_clock_skew -setup \
    > /work/physical/reports/cts_setup_skew.rpt
report_clock_skew -hold \
    > /work/physical/reports/cts_hold_skew.rpt

puts "\n===== STAGE 14: REPORT SETUP PATHS ====="
report_checks -path_delay max -group_path_count 10 \
    -format full_clock_expanded \
    > /work/physical/reports/cts_setup_paths.rpt

puts "\n===== STAGE 15: REPORT HOLD PATHS ====="
report_checks -path_delay min -group_path_count 10 \
    -format full_clock_expanded \
    > /work/physical/reports/cts_hold_paths.rpt

puts "\n===== CTS FLOW COMPLETED ====="
