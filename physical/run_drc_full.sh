#!/bin/bash
cd /work/AES_RTL2GDS
GDS=/work/AES_RTL2GDS/physical/results/aes_soc_filler_final.gds
DECK=physical/sky130hd_compat.lydrc
REP=physical/reports/aes_soc_drc_full.lyrdb
LOG=physical/reports/aes_soc_drc_full.log
# EDIT these -rd names to match the variables found in Step 1:
/usr/bin/time -v /usr/bin/klayout -b -r "$DECK" \
  -rd input="$GDS" \
  -rd report="$REP" \
  -rd feol=true \
  -rd cu=true \
  > "$LOG" 2>&1
echo "exit: $?"
grep -i "elapsed\|maximum resident" "$LOG"
