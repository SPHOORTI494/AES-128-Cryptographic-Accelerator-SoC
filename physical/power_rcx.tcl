set P /OpenROAD-flow-scripts/flow/platforms/sky130hd
read_liberty $P/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
read_db /work/AES_RTL2GDS/physical/results/antenna_trial_filler.odb
read_sdc /work/AES_RTL2GDS/constraints/aes_soc.sdc
source $P/setRC.tcl
set_propagated_clock [all_clocks]
read_spef /work/AES_RTL2GDS/physical/results/aes_soc_rcx.spef
report_power
exit
