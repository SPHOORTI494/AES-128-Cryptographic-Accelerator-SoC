read_db /work/physical/results/pdn_ring_manual.odb

puts "\n===== CHECKING VDD CONNECTIVITY ====="
check_power_grid -net VDD \
  -error_file /work/physical/reports/pdn_ring_vdd_errors.rpt

puts "\n===== CHECKING VSS CONNECTIVITY ====="
check_power_grid -net VSS \
  -error_file /work/physical/reports/pdn_ring_vss_errors.rpt

puts "\n===== CONNECTIVITY CHECK COMPLETED ====="
