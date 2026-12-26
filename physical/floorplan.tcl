# ============================================================
# Manual RTL-to-GDSII Flow
# Stage: Floorplan Initialization
# Design: aes_soc
# Platform: Sky130HD
# ============================================================

# 1. Load timing library
read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

# 2. Load technology and standard-cell LEF
read_lef /sky130hd/lef/sky130_fd_sc_hd.tlef
read_lef /sky130hd/lef/sky130_fd_sc_hd_merged.lef

# 3. Read synthesized gate-level netlist
read_verilog /work/output/aes_soc_netlist.v

# 4. Link design
link_design aes_soc

# 5. Read original timing constraints (20 ns)
read_sdc /work/constraints/aes_soc.sdc

# 6. Initialize floorplan
# Die: 480.2 x 480.2 um
# Core: 460.2 x 460.2 um
# Target utilization: approximately 40%

initialize_floorplan \
    -die_area  {0 0 480.2 480.2} \
    -core_area {10 10 470.2 470.2} \
    -site unithd

# 7. Save floorplan
write_def /work/physical/results/floorplan.def
write_db /work/physical/results/floorplan.odb

puts "=========================================="
puts "AES-128 FLOORPLAN INITIALIZATION COMPLETE"
puts "Design: aes_soc"
puts "Platform: Sky130HD"
puts "Target utilization: 40%"
puts "=========================================="
