# Stage: Check PDN configuration for AES-128

read_db /work/physical/results/tapcell_manual.odb

# Load Sky130 HD power-grid configuration
source /sky130hd/pdn.tcl

# Validate configuration without generating straps
pdngen -check_only

puts "AES PDN configuration check completed."
