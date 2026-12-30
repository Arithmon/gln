#!/usr/bin/env python3
"""Materialize the full pinned 23-module native source cone, with only the
three umbrella Mathlib imports narrowed to a sufficient tested import list.

No declaration bodies, proof terms or axioms are replaced. This isolated
probe is not a build of the original umbrella-import project.
"""
from pathlib import Path
import argparse, re, subprocess

PIN = "9924a353b78b2920c20fdf585ae0e302d6206451"
ROOTS = ["GaussianModel.Foundations.ChargedBits.InitialAction",
         "GaussianModel.Foundations.Slopes.Morphism"]
IMPORTS = [
    "Mathlib.Tactic", "Mathlib.NumberTheory.NumberField.House",
    "Mathlib.NumberTheory.NumberField.Completion.FinitePlace",
    "Mathlib.NumberTheory.Padics.HeightOneSpectrum",
    "Mathlib.MeasureTheory.Measure.Haar.Unique",
    "Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar",
    "Mathlib.MeasureTheory.Function.L2Space",
    "Mathlib.Topology.Maps.Proper.CompactlyGenerated",
    "Mathlib.Topology.MetricSpace.IsometricSMul",
    "Mathlib.LinearAlgebra.Finsupp.LinearCombination",
    "Mathlib.LinearAlgebra.Matrix.Adjugate", "Mathlib.Data.Matrix.Block",
    "Mathlib.LinearAlgebra.Matrix.Reindex",
    "Mathlib.Analysis.SpecialFunctions.ExpDeriv",
    "Mathlib.Topology.Algebra.Group.OpenMapping",
]
p = argparse.ArgumentParser(description=__doc__)
p.add_argument("checkout", type=Path)
p.add_argument("destination", type=Path)
a = p.parse_args()
root, dest = a.checkout.resolve(), a.destination.resolve()
if dest == root or root in dest.parents:
    p.error("destination must be outside the original checkout")
for f in ("GaussianModel", "ArithmonNativeImports.lean", "native-order.txt"):
    if (dest/f).exists():
        p.error(f"refusing to overwrite {dest/f}; use a fresh workspace")
seen, order, files = set(), [], {}
changed = []
def visit(m):
    if m in seen:
        return
    seen.add(m)
    if m == "Mathlib":
        return
    path = Path(m.replace(".", "/") + ".lean")
    if not m.startswith("GaussianModel."):
        p.error(f"unexpected native source dependency {m}")
    source = (root/path).read_bytes()
    pinned = subprocess.check_output(["git", "-C", str(root), "show", f"{PIN}:{path.as_posix()}"])
    if source != pinned:
        p.error(f"source differs from pin: {path}")
    for imports in re.findall(rb"(?m)^import ([^\n]+)", source):
        for imp in imports.decode().split():
            visit(imp)
    new = source.replace(b"import Mathlib\n", b"import ArithmonNativeImports\n", 1)
    if new != source:
        changed.append(m)
    files[path] = new
    order.append(m)
for m in ROOTS:
    visit(m)
assert len(order) == 23
assert set(changed) == {
    "GaussianModel.Foundations.LinearAlgebra.Basic",
    "GaussianModel.Foundations.LinearAlgebra.Lattice",
    "GaussianModel.Foundations.Flow.Defs",
}
dest.mkdir(parents=True, exist_ok=True)
for path, source in files.items():
    out = dest/path
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_bytes(source)
(dest/"ArithmonNativeImports.lean").write_text("".join(f"import {m}\n" for m in IMPORTS))
(dest/"native-order.txt").write_text("\n".join(order)+"\n")
print("23 native source bodies match pin; replaced exactly 3 Mathlib import headers.")
