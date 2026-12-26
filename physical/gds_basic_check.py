import pya

layout = pya.Layout()
layout.read("/work/AES_RTL2GDS/physical/results/aes_soc_filler_final.gds")

print("DBU:", layout.dbu)
print("Top cells:", [c.name for c in layout.top_cells()])
print("Total cell definitions:", layout.cells())

for cell in layout.top_cells():
    b = cell.bbox()
    print("Top:", cell.name)
    print("Bounding box (um):",
          round(b.width() * layout.dbu, 3),
          "x", round(b.height() * layout.dbu, 3))
