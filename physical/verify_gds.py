import pya
from collections import Counter

gds_path = "/work/AES_RTL2GDS/physical/results/aes_soc_filler_final.gds"

layout = pya.Layout()
layout.read(gds_path)

print("\n========== GDS STRUCTURAL VERIFICATION ==========")
print("File:", gds_path)
print("DBU:", layout.dbu, "microns")

top_cells = list(layout.top_cells())
print("\nTop cells:", [c.name for c in top_cells])
print("Total cell definitions:", sum(1 for _ in layout.each_cell()))

for top in top_cells:
    bbox = top.bbox()
    print("\nTop cell:", top.name)
    print("Bounding box (um):",
          round(bbox.width() * layout.dbu, 3), "x",
          round(bbox.height() * layout.dbu, 3))
    print("Bounding box coordinates (um):",
          [round(v * layout.dbu, 3) for v in
           (bbox.left, bbox.bottom, bbox.right, bbox.top)])

    master_counts = Counter()
    for inst in top.each_inst():
        master = layout.cell(inst.cell_index)
        master_counts[master.name] += 1

    print("Direct instances in top cell:", sum(master_counts.values()))
    print("Filler instances:")
    for name, count in sorted(master_counts.items()):
        if "__fill_" in name:
            print(" ", name, ":", count)

print("\n========== LAYER GEOMETRY ==========")
for li in layout.layer_indexes():
    info = layout.get_info(li)
    count = 0
    for cell in layout.each_cell():
        count += sum(1 for _ in cell.shapes(li).each())
    if count:
        print("Layer", info.layer, "Datatype", info.datatype,
              "Name", info.name, "Shapes", count)

print("\n========== END ==========")
