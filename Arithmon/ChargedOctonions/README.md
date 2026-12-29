# Arithmon charged octonion witnesses — experimental branch

This is a focused, independent contribution on the Arithmon fork, not a claim about a new GL(n) automorphy result. No upstream module, challenge statement, or build file is changed.

* Pinned base: `9924a353b78b2920c20fdf585ae0e302d6206451`; Lean 4.34.1; Mathlib `d13f23b723b8a846827a245b89c10fc7d3f11612`.
* Native definitions match the relevant challenge export: `GaussianModel/Foundations/ChargedBits/LargeMatrices.lean` (factorial-sized sequence, not a linear-size substitute), `InitialAction.lean` (IsMorphism, FirstWorld), `GaussianModel/Foundations/Slopes/Morphism.lean` (native total graph maps and Mor.comp/add_const/add/mono), and `Slopes/Degree.lean` (deg, volume comparison).
* `PROOF.md`: ordinary mathematical derivation against FirstWorld; exact minimal finite prime-divisor combination and positive graph-height lower bound for specified amplified sequences. The scalar extraction is proven by bounded integral Bezout combinations of maximal minors. The full sequence and all-power proof are not yet formalized in Lean.
* `FiniteCertificate.lean`: finite integer checks on the 30 stored marked codes, their doubled integral bases, inverse Gram witnesses, and exact coefficient denominator profiles. `cases.all verify = true` uses `native_decide` (explicit trust in Lean's native evaluation, printed axiom); the 7/15/8 count and distinctness checks use kernel `decide`. This is not a Lean orbit-exhaustiveness proof or a construction of FirstWorld.
* `replay/`: independent exact Python/Fraction/SymPy controls on the chosen seeds and amplified block identities, including negative tests. No giant factorial block matrices are allocated.

## Replay

From the repository root, with the pinned Lean toolchain installed:
```sh
lean Arithmon/ChargedOctonions/FiniteCertificate.lean
cd Arithmon/ChargedOctonions/replay
python3 height_growth.py
python3 gln_minimal_divisor.py
python3 gln_half_rank_audit.py
```
Python tests require SymPy 1.14.0 for the matrix controls (the witness generator uses the standard library only). The original run used Python 3.12.16; generated seed data are checked against the archive by the pipeline below.

The arithmetic witness input is the 30 marked Hamming-code lattices with integral basis given by half the stored doubled rows. For each basis triple, the scalar numerator is the signed octonion product contracted against the third basis vector, with denominator 4. The Gram matrix (twice the usual Euclidean pairing) is integral unimodular, so coefficient denominator 1, 2 or 4 detects multiplication closure. For the 23 nonclosed markings choose `q=(ab) conjugate(c)` from actual basis triples with maximal trace denominator. Set A to left multiplication by q. Seeds have norm one; A has determinant one, preserves the perfect pairing, and satisfies A²−t A+I=0 with t=odd/2^d. The exact mod-2 rank-four certificate for 2^d A and the recurrence A^m=U_(m-1)A−U_(m-2)I (U_0=1,U_1=t,U_(k+1)=tU_k−U_(k-1)) give integral 2^(md)A^m with the same rank-four reduction for all m. Thus primes other than 2 are uncharged and the archimedean norm is uniformly bounded in the marked basis. This is the v0.7 input to the half-rank proof, not an assumption that all octonionic orders are classified in Lean.

The first proof target after the finite controls is the native-degree end (adapt the existing Mor calculus rather than introduce new axioms): transfer IsMorphism to Lin.Map, compose charging twists, and prove the identity calibration. Then construct the actual Large sequence and prove its coefficient SizeLe and extraction identities in Lean. Keep finite receipts and the model-conditional statements distinct.

## Stage 2: kernel-checked defect logic

`DefectLogic.lean` proves three abstract, real-valued defect-calculus lemmas with the ordinary Lean axioms only: half-rank extraction, quantitative height lower bound, and minimum-charge lower bound at every spot. The finite-prime coordinate calibration, defect laws, scalar inverse and determinant identity are explicit hypotheses, not newly declared axioms. The file deliberately avoids pretending to instantiate native GLn's model. It compiles against pinned Mathlib with narrowly scoped imports. Run:
```sh
lake env lean Arithmon/ChargedOctonions/DefectLogic.lean
```

For connecting these premises to native `Lin.Map.Mor`, `prepare_native_probe.py` creates a standalone build probe from the 23 unmodified native source modules in the dependency cone plus the original manifest. It verifies source bytes against the pin and leaves the fork unchanged. The native imports use top-level `Mathlib`; therefore even this reduced build can require substantial CPU, RAM and disk. Do not equate this preparation, the finite certificate, or the defect-calculus proof with kernel verification of the full native bridge.
```sh
python3 Arithmon/ChargedOctonions/prepare_native_probe.py . /your/scratch/gln-probe
cd /your/scratch/gln-probe
lake exe cache get Mathlib
lake build +GaussianModel.Foundations.ChargedBits.InitialAction +GaussianModel.Foundations.Slopes.Morphism
```

## Stage 2: marked matrix witnesses

`MatrixWitness.lean` checks all 23 actual nonclosed seed certificates in Lean: raw basis triple to q numerator, norm one, odd reduced trace numerator, exact identity relating standard octonion multiplication to X=2^d A in the marked basis, integer quadratic recurrence, invariant Gram pairing, determinant 2^(8d), and rank-four reduction modulo 2 (row-span cardinality 16). The checks use `native_decide`, with its reported trust boundary. The exact index coverage of all nonclosed markings uses `decide` and no native computation axiom. This verifies the finite hypotheses used by the paper all-power proof, not the proof of that recurrence for all exponents.

From the fork root, build the local certificate dependency without editing Lake:
```sh
mkdir -p .lake/build/lib/lean/Arithmon/ChargedOctonions
lean -o .lake/build/lib/lean/Arithmon/ChargedOctonions/FiniteCertificate.olean Arithmon/ChargedOctonions/FiniteCertificate.lean
LEAN_PATH=.lake/build/lib/lean lean Arithmon/ChargedOctonions/MatrixWitness.lean
```

## Stage 3: kernel-only recurrence and residue for all powers

`KernelRecurrence.lean` checks the concrete rank-four row certificates (16 distinct binary combinations of four selected rows containing all eight rows), all 23 quadratic recurrences, the actual seed/left-action/Gram identities, and all 30 perfect Gram inverse certificates by ordinary `decide`, without using the imported `native_decide` theorem. Printed axiom dependencies are only `propext`.

`PowerResidue.lean` proves that the integer quadratic relation reduces to idempotence modulo 2 when the trace numerator is odd and the denominator is even. Idempotence gives identical reduction for every positive power by induction. `WitnessPowerResidue.lean` connects this to the actual 23 matrices, with the concrete `Matrix (Fin 8) (Fin 8) ℤ` equations and parity hypotheses checked by ordinary `decide`. Its theorem `actual_witness_all_powers` is universal in the exponent and depends only on ordinary Lean axioms (printed in the log). This is not yet a formal Smith-valuation or height proof in the native GLn model, but the all-power residue condition required for the arithmetic extraction is now kernel checked, rather than extrapolated from the finite power tests.

Replay after building the preceding FiniteCertificate dependency:
```sh
LEAN_PATH=.lake/build/lib/lean lean -o .lake/build/lib/lean/Arithmon/ChargedOctonions/MatrixWitness.olean Arithmon/ChargedOctonions/MatrixWitness.lean
LEAN_PATH=.lake/build/lib/lean lean Arithmon/ChargedOctonions/KernelRecurrence.lean
lake env lean -o .lake/build/lib/lean/Arithmon/ChargedOctonions/PowerResidue.olean Arithmon/ChargedOctonions/PowerResidue.lean
lake env lean Arithmon/ChargedOctonions/WitnessPowerResidue.lean
```
