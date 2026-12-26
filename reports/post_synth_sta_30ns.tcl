
# ==========================================
# AES SoC POST-SYNTHESIS STATIC TIMING ANALYSIS
# Tool: OpenSTA
# Technology: SkyWater SKY130 HD
# ==========================================

# Load standard-cell timing library
read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

# Read synthesized gate-level netlist
read_verilog /work/output/aes_soc_netlist.v

# Link the top-level design
link_design aes_soc

# Read timing constraints
read_sdc /work/constraints/aes_soc_30ns_test.sdc

puts "\n===== AES POST-SYNTHESIS TIMING PATHS ====="

# Maximum-delay analysis
report_checks -path_delay max -group_count 10

puts "\n===== WORST SETUP SLACK ====="
report_worst_slack -max

puts "\n===== TOTAL NEGATIVE SLACK ====="
report_tns -max

puts "\n===== TIMING CONSTRAINT CHECK ====="
check_setup

puts "\n===== MINIMUM-DELAY PATHS ====="
report_checks -path_delay min -group_count 5
