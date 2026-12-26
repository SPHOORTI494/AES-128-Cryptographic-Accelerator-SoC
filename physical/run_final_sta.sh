#!/usr/bin/env bash
set -Eeuo pipefail

# Host paths
HOST="/work/AES_RTL2GDS"
REPORTS="$HOST/physical/reports"
RESULTS="$HOST/physical/results"

# Docker paths (project mounted at /work)
CONT="/work"
ODB="$CONT/physical/results/antenna_trial_filler.odb"
SDC="$CONT/constraints/aes_soc.sdc"
GUIDE="$CONT/physical/results/antenna_trial_global_route.guide"
LIB="/sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib"
OPENROAD="/OpenROAD-flow-scripts/tools/install/OpenROAD/bin/openroad"
CONTAINER="e0ae51b8190a"

mkdir -p "$REPORTS"

echo "Checking host files..."
for f in \
    "$RESULTS/antenna_trial_filler.odb" \
    "$HOST/constraints/aes_soc.sdc" \
    "$RESULTS/antenna_trial_global_route.guide"
do
    if [[ ! -f "$f" ]]; then
        echo "ERROR: Host file not found: $f"
        echo "Available result files:"
        find "$RESULTS" -maxdepth 1 -type f \
            \( -name '*.odb' -o -name '*.guide' -o -name '*.spef' \) \
            -printf '%f\n' | sort
        exit 1
    fi
done

echo "Checking Docker files..."
sudo docker exec "$CONTAINER" bash -lc "
    test -x '$OPENROAD' &&
    test -f '$LIB' &&
    test -f '$ODB' &&
    test -f '$SDC' &&
    test -f '$GUIDE'
" || {
    echo "ERROR: A required file is unavailable inside Docker."
    exit 1
}

# Generate the STA Tcl script on the host.
cat > "$HOST/physical/final_sta_run.tcl" <<'TCL'
puts "===== AES SOC FINAL POST-ROUTE STA ====="

read_liberty /sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
read_db /work/physical/results/antenna_trial_filler.odb
read_sdc /work/constraints/aes_soc.sdc

source /sky130hd/setRC.tcl
read_guides /work/physical/results/antenna_trial_global_route.guide

set_propagated_clock [all_clocks]
estimate_parasitics -global_routing

puts "===== SETUP WNS ====="
report_worst_slack -max

puts "===== SETUP TNS ====="
report_tns -max

puts "===== HOLD WNS ====="
report_worst_slack -min

puts "===== HOLD TNS ====="
report_tns -min

puts "===== SETUP PATHS ====="
report_checks -path_delay max -group_path_count 10 \
    -format full_clock_expanded -digits 4

puts "===== HOLD PATHS ====="
report_checks -path_delay min -group_path_count 10 \
    -format full_clock_expanded -digits 4

puts "===== ELECTRICAL CHECKS ====="
report_check_types -violators -max_slew -digits 4
report_check_types -violators -max_capacitance -digits 4
report_check_types -violators -max_fanout -digits 4

puts "===== STA COMPLETED ====="
exit
TCL

echo "Running STA on final ODB..."

sudo docker exec "$CONTAINER" \
    "$OPENROAD" -no_init -exit /work/physical/final_sta_run.tcl \
    2>&1 | tee "$REPORTS/aes_soc_final_sta.log"

# Parse the four explicitly reported metrics.
python3 - "$REPORTS/aes_soc_final_sta.log" "$REPORTS" <<'PY'
import re
import sys
import csv
from pathlib import Path

log = Path(sys.argv[1]).read_text(errors="replace")
out = Path(sys.argv[2])

patterns = {
    "Setup WNS": r"worst slack max\s+([-+]?(?:\d+(?:\.\d*)?|\.\d+)(?:[eE][-+]?\d+)?)",
    "Setup TNS": r"tns max\s+([-+]?(?:\d+(?:\.\d*)?|\.\d+)(?:[eE][-+]?\d+)?)",
    "Hold WNS":  r"worst slack min\s+([-+]?(?:\d+(?:\.\d*)?|\.\d+)(?:[eE][-+]?\d+)?)",
    "Hold TNS":  r"tns min\s+([-+]?(?:\d+(?:\.\d*)?|\.\d+)(?:[eE][-+]?\d+)?)",
}

values = {}
for name, pattern in patterns.items():
    matches = re.findall(pattern, log, re.IGNORECASE)
    if not matches:
        raise SystemExit(
            f"ERROR: Could not parse {name} from STA log. "
            "No summary table was generated. Inspect the full log."
        )
    values[name] = float(matches[-1])

rows = [
    ("Setup WNS", values["Setup WNS"], "ns",
     "PASS" if values["Setup WNS"] >= 0 else "FAIL"),
    ("Setup TNS", values["Setup TNS"], "ns",
     "PASS" if abs(values["Setup TNS"]) < 1e-9 else "FAIL"),
    ("Hold WNS", values["Hold WNS"], "ns",
     "PASS" if values["Hold WNS"] >= 0 else "FAIL"),
    ("Hold TNS", values["Hold TNS"], "ns",
     "PASS" if abs(values["Hold TNS"]) < 1e-9 else "FAIL"),
]

csv_file = out / "aes_soc_final_sta_summary.csv"
md_file = out / "aes_soc_final_sta_summary.md"

with csv_file.open("w", newline="") as f:
    writer = csv.writer(f)
    writer.writerow(["Metric", "Value", "Unit", "Status"])
    for row in rows:
        writer.writerow([row[0], f"{row[1]:.4f}", row[2], row[3]])

with md_file.open("w") as f:
    f.write("# AES SoC Final STA Summary\n\n")
    f.write("Corner: Sky130HD TT, 25°C, 1.80 V  \n")
    f.write("Clock period: 20 ns  \n")
    f.write("Parasitics: global-route guide-based estimation  \n\n")
    f.write("| Metric | Value | Unit | Status |\n")
    f.write("|---|---:|---|---|\n")
    for name, value, unit, status in rows:
        f.write(f"| {name} | {value:.4f} | {unit} | **{status}** |\n")

print("\n========== AES SOC TIMING SUMMARY ==========")
print(f"{'Metric':<14} {'Value':>12} {'Unit':<5} {'Status'}")
print("-" * 45)
for name, value, unit, status in rows:
    print(f"{name:<14} {value:>12.4f} {unit:<5} {status}")

print(f"\nMarkdown report: {md_file}")
print(f"CSV report:      {csv_file}")
PY
