import re
from pathlib import Path

root = Path("/work/AES_RTL2GDS")
verilog = root / "physical/results/lvs/aes_soc_final_physical.v"
library = Path("/opt/asic-learning/OpenROAD-flow-scripts/flow/platforms/sky130hd/cdl/sky130hd.cdl")
output = root / "physical/results/lvs/aes_soc_reference.cdl"

vtext = verilog.read_text()
ctext = library.read_text()

# Read standard-cell CDL subcircuit pin orders.
subckts = {}
for match in re.finditer(r"(?im)^\s*\.subckt\s+(\S+)\s+([^\r\n]+)", ctext):
    subckts[match.group(1)] = match.group(2).split()

# Extract standard-cell instances and their named Verilog connections.
pattern = re.compile(
    r"(?ms)^\s*(sky130_fd_sc_hd__\w+)\s+"
    r"(\\?\S+)\s*\((.*?)\)\s*;"
)

instances = []
errors = []

for match in pattern.finditer(vtext):
    cell, inst, body = match.groups()

    if cell not in subckts:
        errors.append(f"Missing CDL definition: {cell}")
        continue

    connections = {}
    for pin, net in re.findall(r"\.([A-Za-z0-9_]+)\s*\((.*?)\)", body, re.S):
        connections[pin] = net.strip()

    expected = subckts[cell]
    missing = [p for p in expected if p not in connections]
    extra = [p for p in connections if p not in expected]

    # CTS dummy loads intentionally have an unconnected output.
    if (inst.startswith("clkload") and len(missing) == 1
            and missing[0] in {"X", "Y"} and not extra):
        connections[missing[0]] = "NC_" + inst
        missing = []

    if missing or extra:
        errors.append(f"{inst} {cell}: missing={missing}, extra={extra}")
        continue

    instances.append((cell, [connections[p] for p in expected]))

if errors:
    print("ERRORS:")
    for error in errors[:30]:
        print(error)
    raise SystemExit(f"Stopped: {len(errors)} validation errors")

top_ports = [
    "clk", "led_busy", "led_done", "led_error", "rst_n",
    "uart_rx_pin", "uart_tx_pin", "VDD", "VSS"
] + [f"led_data[{i}]" for i in range(8)]

net_map = {}

def clean_net(raw):
    raw = raw.strip()
    if raw in top_ports:
        return raw
    if raw not in net_map:
        value = raw[1:] if raw.startswith("\\") else raw
        net_map[raw] = "N" + value.encode("utf-8").hex().upper()
    return net_map[raw]

top_lines = [
    "* AES-128 final physical reference netlist",
    ".SUBCKT aes_soc " + " ".join(top_ports)
]

for index, (cell, nets) in enumerate(instances):
    nodes = " ".join(clean_net(net) for net in nets)
    top_lines.append(f"XU{index} {nodes} {cell}")

top_lines.extend([".ENDS aes_soc", ""])

# Put library definitions before the top-level reference subcircuit.
output.write_text(ctext + "\n" + "\n".join(top_lines))

print(f"Generated: {output}")
print(f"Instances converted: {len(instances)}")
print(f"Unique cell types used: {len(set(x[0] for x in instances))}")
print(f"CDL library definitions: {len(subckts)}")
print(f"Internal nets mapped: {len(net_map)}")
print(f"Top-level pins: {len(top_ports)}")
print("Pin-order validation: PASSED")
