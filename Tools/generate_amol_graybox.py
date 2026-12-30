#!/usr/bin/env python3
"""Generate a simple, editable OBJ graybox for the Amol vertical slice.
Units are metres. This is a conceptual gameplay blockout, not survey-grade GIS.
"""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "Content" / "Models"
OUT.mkdir(parents=True, exist_ok=True)
obj = ["# AMOL: AFTER THE FALL - conceptual city blockout", "mtllib amol_graybox.mtl"]
verts = []
faces = []

def box(name, x, y, z, sx, sy, sz, mat):
    base = len(verts) + 1
    verts.extend([
        (x-sx/2,y,z-sz/2),(x+sx/2,y,z-sz/2),(x+sx/2,y+sy,z-sz/2),(x-sx/2,y+sy,z-sz/2),
        (x-sx/2,y,z+sz/2),(x+sx/2,y,z+sz/2),(x+sx/2,y+sy,z+sz/2),(x-sx/2,y+sy,z+sz/2),
    ])
    faces.extend((name,mat,[(base+a,base+b,base+c,base+d)]) for a,b,c,d in [
        (0,1,2,3),(5,4,7,6),(4,0,3,7),(1,5,6,2),(3,2,6,7),(4,5,1,0)])

# Ground surface is exactly y=0 so roads and buildings sit visibly above it.
box("Ground_Plot", 0,-0.5,0, 180,0.5,150,"ground")
box("Main_Asphalt", 0,-0.05,0, 18,0.12,145,"asphalt")
box("Side_Road_West", -34,-0.04,0, 12,0.12,145,"asphalt")
box("Side_Road_East", 34,-0.04,0, 12,0.12,145,"asphalt")

# Haraz river corridor and the road bridge crossing it.
box("Haraz_River", 0,-0.25,43, 175,0.25,24,"water")
box("Haraz_Bridge_Deck", 0,1.2,43, 28,1.0,10,"concrete")
for x in (-12,12):
    box(f"Bridge_Abutment_{x}",x,0.2,43,2.0,2.2,13,"concrete")
for x in (-7,0,7):
    box(f"Bridge_Pier_{x}",x,-0.8,43,1.2,2.0,2.0,"concrete")

blocks = [
    (-48,-48,3,18,8,18),(-25,-48,4,17,11,20),(25,-48,3,19,9,17),(49,-48,4,17,12,22),
    (-49,-18,2,17,7,18),(-25,-18,3,18,9,19),(25,-18,4,18,12,18),(49,-18,2,16,7,18),
    (-48,16,4,17,12,19),(-25,16,3,18,8,18),(25,16,3,17,9,18),(49,16,4,18,12,20),
    (-48,68,2,20,7,19),(-24,68,3,19,10,20),(24,68,3,18,9,18),(49,68,2,20,7,18),
    (-67,0,2,16,7,18),(67,0,3,16,9,18),(-67,45,2,18,7,17),(67,45,2,18,7,17),
]
for i,(x,z,floors,sx,_,sz) in enumerate(blocks):
    h = floors * 3.2
    mat = "building_a" if i % 3 == 0 else ("building_b" if i % 3 == 1 else "building_c")
    box(f"Building_{i+1:02d}",x,0,z,sx,h,sz,mat)

for i,x in enumerate(range(-60,61,15)):
    box(f"Market_Stall_{i}",x,0,-68,8,2.8,5,"building_b")
for i,x in enumerate((-16,-8,8,16)):
    box(f"Road_Blocker_{i}",x,0,-8,1.2,1.0,1.2,"concrete")
for i,(x,z) in enumerate([(-75,-35),(-75,5),(-75,55),(75,-35),(75,5),(75,55),(-58,92),(58,92)]):
    box(f"Tree_Trunk_{i}",x,0,z,0.8,5.0,0.8,"wood")
    box(f"Tree_Canopy_{i}",x,5.5,z,4.2,5.0,4.2,"foliage")

for v in verts:
    obj.append("v %.3f %.3f %.3f" % v)
current = None
for name,mat,polys in faces:
    if mat != current:
        obj.append("usemtl " + mat)
        current = mat
    for p in polys:
        obj.append("f " + " ".join(map(str,p)))
(OUT / "amol_graybox.obj").write_text("\n".join(obj)+"\n", encoding="utf-8")

mtl = '''newmtl ground
Kd 0.22 0.25 0.19
Ka 0.05 0.05 0.05

newmtl asphalt
Kd 0.12 0.13 0.14
Ka 0.03 0.03 0.03

newmtl water
Kd 0.08 0.20 0.24
Ka 0.02 0.05 0.06

newmtl concrete
Kd 0.38 0.39 0.37
Ka 0.05 0.05 0.05

newmtl building_a
Kd 0.54 0.48 0.39
Ka 0.06 0.05 0.04

newmtl building_b
Kd 0.38 0.43 0.44
Ka 0.04 0.05 0.05

newmtl building_c
Kd 0.58 0.55 0.47
Ka 0.05 0.05 0.04

newmtl wood
Kd 0.22 0.13 0.08
Ka 0.03 0.02 0.01

newmtl foliage
Kd 0.12 0.23 0.12
Ka 0.02 0.04 0.02
'''
(OUT / "amol_graybox.mtl").write_text(mtl, encoding="utf-8")
print(f"Wrote {OUT / 'amol_graybox.obj'} with {len(verts)} vertices and {len(faces)} face groups")
