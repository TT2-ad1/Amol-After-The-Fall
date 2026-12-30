#!/usr/bin/env python3
"""Validate the generated OBJ graybox's basic structure and material references."""
from pathlib import Path
import re
import sys

root = Path(__file__).resolve().parents[1]
obj_path = root / "Content" / "Models" / "amol_graybox.obj"
mtl_path = root / "Content" / "Models" / "amol_graybox.mtl"

if not obj_path.is_file() or not mtl_path.is_file():
    raise SystemExit("Missing graybox OBJ or MTL file")

vertices = 0
faces = 0
materials_used = set()
indices = []
for raw in obj_path.read_text(encoding="utf-8").splitlines():
    line = raw.strip()
    if line.startswith("v "):
        vertices += 1
    elif line.startswith("usemtl "):
        materials_used.add(line.split(maxsplit=1)[1])
    elif line.startswith("f "):
        faces += 1
        for token in line.split()[1:]:
            index = token.split("/")[0]
            if not re.fullmatch(r"-?\d+", index):
                raise SystemExit(f"Invalid face index token: {token}")
            indices.append(int(index))

material_names = {
    line.split(maxsplit=1)[1]
    for line in mtl_path.read_text(encoding="utf-8").splitlines()
    if line.startswith("newmtl ")
}
invalid = [i for i in indices if i == 0 or abs(i) > vertices]
missing = sorted(materials_used - material_names)

if invalid:
    raise SystemExit(f"Invalid vertex references found: {invalid[:8]}")
if missing:
    raise SystemExit(f"Materials referenced but not defined: {missing}")
if vertices == 0 or faces == 0:
    raise SystemExit("OBJ contains no geometry")

print(f"OK: {vertices} vertices, {faces} faces, {len(materials_used)} materials.")
