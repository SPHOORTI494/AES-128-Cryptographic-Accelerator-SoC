# Load Sky130 technology and standard-cell information
read_lef /sky130hd/lef/sky130_fd_sc_hd.tlef
read_lef /sky130hd/lef/sky130_fd_sc_hd_merged.lef
read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

# Load generated AES PDN database
read_db /work/physical/results/pdn_manual.odb

puts "\n===== SKY130 GLOBAL CONNECTION RULES ====="
source /sky130hd/pdn.tcl

puts "\n===== PDN POWER GRID CHECK ====="
check_power_grid -net VDD
check_power_grid -net VSS

puts "\n===== CHECK COMPLETED ====="
