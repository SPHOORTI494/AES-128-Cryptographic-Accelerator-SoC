file mkdir /work/physical/results
file mkdir /work/physical/reports
file mkdir /work/physical/logs

puts "\n===== STAGE 1: LOAD SKY130HD LIBERTY ====="
read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

puts "\n===== STAGE 2: LOAD ANTENNA GLOBAL-ROUTE DATABASE ====="
read_db /work/physical/results/antenna_trial_global_route.odb

puts "\n===== STAGE 3: LOAD ANTENNA GLOBAL-ROUTE GUIDES ====="
read_guides /work/physical/results/antenna_trial_global_route.guide

puts "\n===== STAGE 4: CONFIGURE ROUTING LAYERS ====="
set_routing_layers -signal met1-met5 -clock met3-met5

puts "\n===== STAGE 5: RUN DETAILED ROUTING ====="
detailed_route \
  -output_drc /work/physical/reports/antenna_trial_detailed_route_drc.rpt \
  -output_guide_coverage /work/physical/reports/antenna_trial_detailed_route_guide_coverage.rpt \
  -drc_report_iter_step 5 \
  -verbose 1

puts "\n===== STAGE 6: CHECK ANTENNA VIOLATIONS ====="
check_antennas \
  -report_file /work/physical/reports/antenna_trial_detailed_route_antenna.rpt

puts "\n===== STAGE 7: SAVE ANTENNA DETAILED-ROUTE DATABASE ====="
write_db /work/physical/results/antenna_trial_detailed_route.odb

puts "\n===== STAGE 8: EXPORT ANTENNA DETAILED-ROUTE DEF ====="
write_def /work/physical/results/antenna_trial_detailed_route.def

puts "\n===== ANTENNA TRIAL DETAILED ROUTING COMPLETED ====="
exit
