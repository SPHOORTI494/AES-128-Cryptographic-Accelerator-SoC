# Check power connectivity on the generated AES PDN

read_db /work/physical/results/pdn_manual.odb

# Apply Sky130 HD power-pin mappings and PDN definitions
source /sky130hd/pdn.tcl

puts "\n===== Checking VDD power grid ====="
check_power_grid -net VDD \
    -error_file /work/physical/reports/vdd_connectivity_errors.rpt

puts "\n===== Checking VSS ground grid ====="
check_power_grid -net VSS \
    -error_file /work/physical/reports/vss_connectivity_errors.rpt

puts "\n===== Power-grid connectivity checks finished ====="
