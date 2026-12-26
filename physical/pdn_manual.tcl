# Stage: PDN generation for AES-128

# Load database after tap-cell insertion
read_db /work/physical/results/tapcell_manual.odb

# Load Sky130 HD power-grid configuration
source /sky130hd/pdn.tcl

# Generate power grid
pdngen

# Save DEF and physical database
write_def /work/physical/results/pdn_manual.def
write_db /work/physical/results/pdn_manual.odb

puts "AES PDN generation completed."
