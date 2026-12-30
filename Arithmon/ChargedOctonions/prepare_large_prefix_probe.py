#!/usr/bin/env python3
"""Materialize only the pinned native Large definitions in an isolated probe.

This is NOT a full native import/FirstWorld build. It checks every source
byte of LargeMatrices.lean, keeps the entire definition/proof prefix up to
Large, and replaces only the import and the unused trailing model structure.
Never run into the original checkout or an installed native module tree.
"""
from pathlib import Path
import argparse, hashlib

p = argparse.ArgumentParser(description=__doc__)
p.add_argument("checkout", type=Path)
p.add_argument("probe", type=Path)
a = p.parse_args()
root, probe = a.checkout.resolve(), a.probe.resolve()
if probe == root or root in probe.parents:
    p.error("probe must be outside the original checkout")
rel = Path("GaussianModel/Foundations/ChargedBits/LargeMatrices.lean")
source = (root / rel).read_bytes()
expected = "59084820092a6da7b722973be52cb82ba32b6326b5caa54d0c9034d911564d4f"
if hashlib.sha256(source).hexdigest() != expected:
    p.error("LargeMatrices.lean differs from pinned 9924a353 source")
start = source.index(b"noncomputable section")
stop = source.index(b"structure LargeMatrices")
body = source[start:stop]
dest = probe / rel
if dest.exists():
    p.error(f"refusing to overwrite {dest}")
dest.parent.mkdir(parents=True, exist_ok=True)
dest.write_bytes(b"import Arithmon.ChargedOctonions.StaticSizeBounds\n\n"
                 + body + b"end GaussianFoundations\n")
print("Verified exact native Large prefix; full native imports omitted.")
print("Prefix SHA-256:", hashlib.sha256(body).hexdigest())
