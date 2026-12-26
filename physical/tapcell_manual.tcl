# Stage: Tap-cell insertion for AES-128

read_db /work/physical/results/io_placement_manual.odb

# Insert Sky130 HD tap cells
tapcell \
    -distance 14 \
    -tapcell_master sky130_fd_sc_hd__tapvpwrvgnd_1

# Save database and DEF
write_def /work/physical/results/tapcell_manual.def
write_db /work/physical/results/tapcell_manual.odb

puts "AES tap-cell insertion completed."
