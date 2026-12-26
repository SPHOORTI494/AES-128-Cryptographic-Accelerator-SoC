
puts "\n===== STAGE 1: LOAD SKY130HD LIBERTY ====="
read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

puts "\n===== STAGE 2: LOAD VERIFIED E1 DATABASE ====="
read_db /work/physical/results/e1_repaired.odb

puts "\n===== STAGE 3: LOAD AES SDC ====="
read_sdc /work/constraints/aes_soc.sdc

puts "\n===== STAGE 4: LOAD SKY130HD RC SETTINGS ====="
source /sky130hd/setRC.tcl

puts "\n===== STAGE 5: CHECK RECOGNIZED CLOCK ====="
puts "Clock object: [get_clocks clk]"

report_clock_properties

puts "\n===== STAGE 6: COUNT CLOCKED REGISTERS ====="
set regs [all_registers -clock [get_clocks clk]]
puts "Clocked register count: [llength $regs]"

puts "\n===== STAGE 7: CHECK CTS COMMAND OPTIONS ====="
help clock_tree_synthesis

puts "\n===== STAGE 8: CHECK CLOCK INVERTER REPAIR OPTIONS ====="
help repair_clock_inverters

puts "\n===== READ-ONLY CTS INSPECTION COMPLETED ====="

