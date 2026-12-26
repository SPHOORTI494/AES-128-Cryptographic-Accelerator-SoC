file mkdir /work/physical/results
file mkdir /work/physical/reports
file mkdir /work/physical/logs

puts "\n===== STAGE 1: LOAD SKY130HD LIBERTY ====="
read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

puts "\n===== STAGE 2: LOAD ANTENNA-REPAIRED DATABASE ====="
read_db /work/physical/results/antenna_trial_repaired.odb

puts "\n===== STAGE 3: LOAD TIMING CONSTRAINTS ====="
read_sdc /work/constraints/aes_soc.sdc

puts "\n===== STAGE 4: LOAD SKY130HD RC PARAMETERS ====="
source /sky130hd/setRC.tcl

puts "\n===== STAGE 5: CONFIGURE ROUTING LAYERS ====="
set_routing_layers -signal met1-met5 -clock met3-met5
set_global_routing_layer_adjustment met1-met5 0.2

puts "\n===== STAGE 6: RUN GLOBAL ROUTING ====="
global_route \
  -guide_file /work/physical/results/antenna_trial_global_route.guide \
  -congestion_report_file /work/physical/reports/antenna_trial_global_route_congestion.rpt \
  -verbose

puts "\n===== STAGE 7: ESTIMATE PARASITICS ====="
estimate_parasitics -global_routing

puts "\n===== STAGE 8: SAVE GLOBAL ROUTE DATABASE ====="
write_db /work/physical/results/antenna_trial_global_route.odb

puts "\n===== STAGE 9: EXPORT GLOBAL ROUTE DEF ====="
write_def /work/physical/results/antenna_trial_global_route.def

puts "\n===== ANTENNA TRIAL GLOBAL ROUTING COMPLETED ====="
exit
