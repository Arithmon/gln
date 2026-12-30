# Development history (December 2026)

Historical notes from Stages 1–11, retained for provenance. Their intermediate verification statuses are not the current release status. Consult [README.md](README.md) for the current result and reproduction instructions.

# Arithmon charged octonion witnesses — experimental branch

This is a focused, independent contribution on the Arithmon fork, not a claim about a new GL(n) automorphy result. No upstream module, challenge statement, or build file is changed.

* Pinned base: `9924a353b78b2920c20fdf585ae0e302d6206451`; Lean 4.34.1; Mathlib `d13f23b723b8a846827a245b89c10fc7d3f11612`.
* Native definitions match the relevant challenge export: `GaussianModel/Foundations/ChargedBits/LargeMatrices.lean` (factorial-sized sequence, not a linear-size substitute), `InitialAction.lean` (IsMorphism, FirstWorld), `GaussianModel/Foundations/Slopes/Morphism.lean` (native total graph maps and Mor.comp/add_const/add/mono), and `Slopes/Degree.lean` (deg, volume comparison).
* `PROOF.md`: ordinary mathematical derivation against FirstWorld; exact minimal finite prime-divisor combination and positive graph-height lower bound for specified amplified sequences. The height is sharpened to the exact value (d/2) log 2 in `HALF_HEIGHT.md` (Stage 9). The scalar extraction is proven by bounded integral Bezout combinations of maximal minors. The elementary all-power identities and coefficient bounds are formalized in Stages 3–8; their native `Admissible`/`SizeLe`/`FirstWorld` interpretation and graph-degree results remain uncompiled.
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

## Stage 4: simplify the integral half-rank left inverse

`BezoutExtraction.lean` checks the adjugate-selector identity and a simpler two-coefficient construction in ordinary Lean. If C=M V is the selected four-column matrix, VᵀV=I, and P selects four rows with odd minor b=det(P C), then
```
U1 = adj(P C) P          U1 C = b I
U2 = Vᵀ adj(M)           U2 C = det(M) I
```
The determinant is a pure dyadic power (its square being a pure dyadic power is sufficient). Hence b and det(M) are coprime. A two-coefficient Bezout relation gives an integer U=x U1+y U2 with U C=I. This avoids a general Smith-transform theorem or all-minors gcd theorem. The determinant-square consequence of the invariant Gram identity is also checked in Lean. All new lemmas have only ordinary Lean axioms, no native-decision dependence.

The ordinary archimedean bound in this alternative construction is polynomial: if entries of M have magnitude ≤H, then |b|≤4!H⁴, |det M|≤8!H⁸, |x|≤|det M| and |y|≤|b|+1. The adjugate bounds yield U=O(H¹¹), thus an archimedean twist at most 11c for H=O(2^(dm)), c=d log2. The original minor-sum proof has a better arch bound (7c), but both yield the same minimal-prime-divisor and half-height lower bound because the archimedean and 2-adic supports are disjoint. The 11c bound is an ordinary arithmetic derivation, not part of the Lean lemma.

```sh
lake env lean Arithmon/ChargedOctonions/BezoutExtraction.lean
cd Arithmon/ChargedOctonions/replay
python gln_two_minor_audit.py
```
The replay uses a fixed odd row minor for each of the 23 witnesses and verifies the two-coefficient adjugate identity for all 368 tested powers, including m=5040, without materializing the full repeated factorial-dimension matrix.

`ActualExtraction.lean` completes the arithmetic **existence** step for the actual 23 matrices: the concrete fixed selectors and odd minors, Gram matrix/inverse and preservation identities are checked with ordinary kernel `decide`; determinant-square and odd-minor persistence for every positive power follow deductively. The theorem `actual_power_left_inverse` proves that every positive power of each selected matrix has an integer left inverse on its fixed four selected columns, with only ordinary Lean axioms. The scalar-factor arithmetic and eventual archimedean growth bound in the full factorial-size sequence, and the connection to native FirstWorld, remain separate obligations; the existence statement alone is not a bound on the chosen inverse.

After compiling the preceding dependencies:
```sh
lake env lean -o .lake/build/lib/lean/Arithmon/ChargedOctonions/WitnessPowerResidue.olean Arithmon/ChargedOctonions/WitnessPowerResidue.lean
lake env lean -o .lake/build/lib/lean/Arithmon/ChargedOctonions/BezoutExtraction.olean Arithmon/ChargedOctonions/BezoutExtraction.lean
lake env lean Arithmon/ChargedOctonions/ActualExtraction.lean
```

## Stage 5: linear archimedean-size extraction

[BOUNDED_EXTRACTION.md](BOUNDED_EXTRACTION.md) sharpens the all-power bound without a full determinant or control on the initial Bezout coefficients. Use the integral scaled inverse (N=G^{-1}M^TG=Q A^{-m}), (Q=2^{dm}), then subtract integer combinations of its complementary rows to reduce the corresponding coordinates of (U_0M) into centered residues modulo (Q^2). The resulting integer left inverse has max-entry at most (5Q) for every positive power. Thus the archimedean SizeLe coefficient is (c=d\log 2), rather than (7c) or (11c). The finite-place bounds and the previous conditional minimum divisor and half-height lower bound are unchanged. This is an ordinary proof, not yet a Lean-checked growth theorem.

```sh
cd Arithmon/ChargedOctonions/replay
python gln_bounded_inverse_audit.py
```
All 368 actual power controls and doubled-column negative controls pass, including m=5040; no factorial-size matrices are materialized.

## Stage 6: trace calibration and shorter minimum-charge proof

[TRACE_HEIGHT.md](TRACE_HEIGHT.md) gives a new exact graph-height calibration for the actual scalar reduced-trace sequence, with height $c=d\log 2$ in any FirstWorld(Q) model. A centered scalar Bezout relation extracts the pure dyadic scalar without attempting to invert a sequence of varying odd numerators. Static rational conjugacy of $A$ to $A^{-1}$ gives equal defects at every divisor. Their sum is the calibrated trace, so the positive height and minimum-divisor proof now bypasses rank-four extraction and the determinant polynomial entirely. The earlier rank-four integral left-inverse theorems remain useful independent arithmetic results. This is ordinary mathematics against the pinned model axioms, not a native Lean formalization.

```sh
cd Arithmon/ChargedOctonions/replay
python gln_trace_height_audit.py
```
The replay constructs all 23 fixed rational involutions and checks 368 scaled conjugacies, exact scalar contractions, and nonprimitive negative controls. Generic quadratic conjugacy, scalar contraction, actual SizeLe and native defect calculus remain formalization targets.

## Stage 7: kernel-checked scalar arithmetic and conjugators

Three new modules compile with the pinned Lean 4.34.1 **using core Lean only**, without rebuilding Mathlib or native GLn. `ScalarContraction.lean` proves dyadic Bezout by induction (parity lifting), linear coefficient bounds (noncentered $|x|\le Q$, $|y|\le 2Q+1$), the reduced-trace energy invariant, and the bound $|b_m|\le 2|z|^m$ for all powers when $4z^2-u^2>0$. `WitnessTraceContraction.lean` checks the discriminant and parity of all 23 actual witnesses by ordinary `decide`, then derives `actual_trace_numerator_all_powers`, including the bounded scalar contraction for every positive exponent, not merely a finite power test. `TraceConjugacyCertificate.lean` checks the 23 specific integer-scaled static rational conjugators: $T^2=\mathrm{scale}^2 I$ and $TX=(uI-X)T$. All new theorems use only standard Lean axioms (printed in the log); imported native-decide receipts are not dependencies. The finite list-matrix identities still need transfer to native Matrix and Large, as do the actual model defect laws and SizeLe. No native graph-height theorem is claimed compiled.

Replay in a standalone checkout of these files with exactly the pinned toolchain:

```sh
mkdir -p .lake/build/lib/lean/Arithmon/ChargedOctonions
lean -o .lake/build/lib/lean/Arithmon/ChargedOctonions/FiniteCertificate.olean Arithmon/ChargedOctonions/FiniteCertificate.lean
LEAN_PATH=.lake/build/lib/lean lean -o .lake/build/lib/lean/Arithmon/ChargedOctonions/MatrixWitness.olean Arithmon/ChargedOctonions/MatrixWitness.lean
LEAN_PATH=.lake/build/lib/lean lean -o .lake/build/lib/lean/Arithmon/ChargedOctonions/ScalarContraction.olean Arithmon/ChargedOctonions/ScalarContraction.lean
LEAN_PATH=.lake/build/lib/lean lean Arithmon/ChargedOctonions/WitnessTraceContraction.lean
LEAN_PATH=.lake/build/lib/lean lean Arithmon/ChargedOctonions/TraceConjugacyCertificate.lean
```

## Stage 8: rational factorial matrix bridge and coefficient bounds

The trace route now reaches ordinary Mathlib matrix rings at the pinned
toolchain and Mathlib revision. `MatrixTraceBridge.lean` checks the six
integer matrix identities (quadratic recurrences, both products, conjugation,
and involution) for all 23 actual witnesses by ordinary kernel `decide`.
The all-power sum, product and intertwining identities follow deductively in
an arbitrary ring. `RationalTraceBridge.lean` divides by the actual dyadic
scale, proving
$$
 A^m+B^m=s_m I,\quad A^m B^m=B^m A^m=I,\quad JA^m=B^mJ,\quad J^2=I
$$
where $B=A^{-1}$ and $s_m=b_m/z^m$. It implements the genuine ring homomorphism
into matrices of dimension $n!$ for $n\ge8$ via block diagonal replication
and a finite type equivalence; the choice of threshold differs only at
finitely many indices from the earlier construction. The same identities,
including the bounded scalar Bezout contraction at every such $n$, are Lean
theorems. No full factorial-size matrices need be evaluated.

`TraceArchBound.lean` derives a uniform rational archimedean coefficient
bound on both powers from the independently proved trace bound $|s_m|\le2$.
Writing $D=A-B$ and $\delta=s_1^2-4\ne0$, one has
$D^2=\delta I$ and
$$
 A^m=s_{m+1}\delta^{-1}D-s_m\delta^{-1}DB.
$$
Only two fixed matrices occur on the right, removing the need for a Gram
comparison in this part of the proof. The explicit finite entry sum gives
a uniform bound also for $B^m$, and the entries of both are integers divided
by $z^m=2^{dm}$. The theorem `factorial_bounds` transfers both properties
to the actual factorial block matrices. These properties are precisely
the elementary coefficient estimates needed for the eventual size bounds;
the interpretation of `Spot.abs`, conversion into `Large`/`SizeLe`,
and native FirstWorld defect calculus remain separate Lean obligations.

All printed axioms in [matrix_trace_bridge.log](matrix_trace_bridge.log)
are standard `propext`, `Classical.choice`, and `Quot.sound`.
There is no `sorryAx` or `native_decide` dependence in the new theorems.

Replay with exactly the pinned Mathlib and Lean toolchain; no native GLn
imports or full GLn build are needed:
```sh
lake exe cache get Mathlib.Data.Matrix.Basic Mathlib.Data.Matrix.Block Mathlib.LinearAlgebra.Matrix.Reindex Mathlib.Tactic.NoncommRing Mathlib.Tactic.FieldSimp Mathlib.Tactic.Ring Mathlib.Algebra.Order.Field.Basic Mathlib.Tactic.Linarith Mathlib.Tactic.Module
mkdir -p .lake/build/lib/lean/Arithmon/ChargedOctonions
for mod in FiniteCertificate MatrixWitness ScalarContraction WitnessTraceContraction TraceConjugacyCertificate MatrixTraceBridge RationalTraceBridge TraceArchBound; do
  lake env lean -o .lake/build/lib/lean/Arithmon/ChargedOctonions/$mod.olean Arithmon/ChargedOctonions/$mod.lean || exit 1
done
```
For a restricted filesystem, set `XDG_CACHE_HOME` to a writable directory.

## Stage 9: exact half height by swap and sum

[HALF_HEIGHT.md](HALF_HEIGHT.md) proves a generic lemma against the pinned `Degrees`
axioms: for any additive automorphism f such that f and f⁻¹ are both morphisms at
one twist P ≥ 0, `2·ht(G_f) ≤ ddeg(P)` and `ht(G_f⁻¹) = ht(G_f)`. Combined with the
Stage 6 trace lower bound, the matrix graph height of the actual witnesses is exact:

| marking class | count | ht(G_f) |
|---|---|---|
| closed (d = 0) | 7 | 0 |
| nonclosed, d = 1 | 15 | (1/2) log 2 |
| nonclosed, d = 2 | 8 | log 2 |

This replaces the interval `(d/2) log 2 ≤ ht(G_f) ≤ d log 2` of Stages 1 and 6. At
the minimal divisor both graph degrees, forward and backward, are saturated. The
existing minimality proof uses conjugator J for arbitrary twists E; for the height
at E = 0 the coordinate swap suffices.

Status, to be kept distinct:
* `HalfHeight.lean` is an abstract inequality skeleton in core Lean (no Mathlib, no
  native import). The `exact` applications, `vol`/`ht` identities and the two
  `IsMorphism` statements are explicit premises, as in `DefectLogic.lean`. Printed
  axioms in [half_height.log](half_height.log) are the three standard ones.
* The derivation of those premises from `Degrees` is ordinary mathematics. The independent review found a shorter native route via `deg_sup_sup` on one graph with opposing twists (see HALF_HEIGHT.md §1a).
* `TraceArchBound.factorial_bounds` supplies the coefficient estimates for A^(n!)
  and its inverse, but the `Spot.abs`/`Admissible`/`SizeLe` link to `mat_morphism`
  is still not compiled. No native graph-height theorem is claimed checked in Lean.

```sh
lean Arithmon/ChargedOctonions/HalfHeight.lean
cd Arithmon/ChargedOctonions/replay
python3 gln_half_height_audit.py
```
The replay checks the premises, their saturation and the value c/2 in an exact
2-adic lattice model of the 23 actual witnesses (299 powers, with negative
controls). It is a consistency check, not a `FirstWorld` model.

## Stage 10: actual rational places and the Large interface

The elementary arithmetic of the trace route is now connected to the literal
place functions used by `Spot.abs`, including **signed** rates.

- `RationalPlaceBounds.lean` identifies the prime over 2 by Mathlib's
  `Rat.HeightOneSpectrum.primesEquiv`, checks its ideal and norm, proves
  `adicAbv ℚ p₂ 2 = 1/2` and `adicAbv ℚ p 2 = 1` for every other prime, and
  proves the rational house formula. No p-adic normalization is supplied
  as a premise.
- `FactorialSizeBounds.lean` defines both true factorial sequences (identity
  at n < 8), proves that they are mutual inverses at **all** indices, and
  gives both all-index finite-support exponential envelopes and eventual
  charge `P = d log(2) · δ₂`.
- `ScalarSizeBounds.lean` proves exact place values and bounds for the
  dyadic scalar S and inverse. In particular S has signed charge P−F, and
  S⁻¹ has F−P, where F = d log(2) · δ∞. A supported constant factor is absorbed
  by any strictly positive exponential slack even for negative rates.
- `TraceSequenceBounds.lean` fixes the bounded integer Bezout choices at
  every index, proves the trace equality eventually and x·trace+y=S at
  every index, and gives the charges P, F, F for trace, x, y.
- `StaticSizeBounds.lean` proves zero eventual charge for **every** fixed
  rational 8-by-8 matrix, with finite support of the all-index envelope
  established by ideal divisibility. This handles the actual conjugators
  even with odd prime denominators. J²=1 and JA=BJ hold at every index.

All five modules were compiled with Lean 4.34.1 and the pinned Mathlib
revision, without the native model; see `sequence_size_bounds.log`. Their
printed theorem dependencies are exactly the three standard axioms.
These are the expanded Admissible and SizeLe predicates for the actual
factorial sequences, not assumptions of any local-value calibration.

### Native Large prefix probe (not the full native import cone)

`NativeLargeBridge.lean` imports the genuine upstream module name and packs
the eight sequences as native `Large ℚ` elements with their exact proved
`SizeLe` bounds. Its identities are in the native subring, with the
appropriate eventual equality for the trace. To test it within a small
environment, `prepare_large_prefix_probe.py` verifies the entire
`LargeMatrices.lean` source hash at the pinned base, materializes its
unchanged prefix (all definitions and proofs of Spot, Admissible, SizeLe
and Large), and substitutes targeted imports for the full import cone.
It omits only the trailing `LargeMatrices` model structure and closes
the namespace. No alternative norm, ring definition, or axiom is used.
The prefix and adapter compiled with `autoImplicit=false`; the log is
`native_large_prefix.log`. This is a source-pinned **prefix probe**, NOT a
compilation against the complete upstream module or FirstWorld.
The full native imports and graph-degree theorem remain the v1.0 gate.

Reproduce in the targeted project from Stage 8, adding these cache roots:

```sh
lake exe cache get Mathlib.NumberTheory.NumberField.House \
  Mathlib.NumberTheory.NumberField.Completion.FinitePlace \
  Mathlib.NumberTheory.Padics.HeightOneSpectrum \
  Mathlib.Analysis.SpecialFunctions.Log.Basic \
  Mathlib.Analysis.SpecialFunctions.ExpDeriv
for mod in RationalPlaceBounds FactorialSizeBounds ScalarSizeBounds \
  TraceSequenceBounds StaticSizeBounds; do
  lean -DautoImplicit=false -o Arithmon/ChargedOctonions/$mod.olean \
    Arithmon/ChargedOctonions/$mod.lean || exit 1
done
# CHECKOUT is the exact fork checkout, PWD is the separate targeted workspace.
python3 Arithmon/ChargedOctonions/prepare_large_prefix_probe.py "$CHECKOUT" "$PWD"
lean -DautoImplicit=false -o GaussianModel/Foundations/ChargedBits/LargeMatrices.olean \
  GaussianModel/Foundations/ChargedBits/LargeMatrices.lean
lean -DautoImplicit=false Arithmon/ChargedOctonions/NativeLargeBridge.lean
```

A clean full native build must instead import the original upstream file
without the probe on its search path. Do not mix the probe's `.olean`
with a full native build.

## Stage 11: native conditional FirstWorld height and minimum-charge theorem (v1.0 candidate)

`NativeGraphTransport.lean` proves degree transport on total graphs under
a native morphism preserving the first coordinate, plus the native addition
height bound, inverse-graph exchange, and the half-height upper bound by
`deg_sup_sup`.

`NativeFirstWorldHeight.lean` now proves, in the actual `FirstWorld ℚ L`
interface, for every one of the 23 specified nonclosed witnesses and every
site, conditional on the given FirstWorld model:

- `native_graph_height`: the graph of the amplified left action has
  height exactly `(d * log 2) / 2` (15 witnesses at d=1, eight at d=2);
- `trace_height_exact`: the scalar reduced-trace graph has height exactly
  `d * log 2`;
- `native_charge_iff`: the **original** `IsMorphism` predicate at any
  divisor E is equivalent to `ddeg (0 ⊔ (P-E)) = 0`, where
  `P=d log(2) · div(p₂)`. This does not assume faithful positivity of
  divisor degree.
- `zero_height_of_neutral_charge`: every genuinely zero-charged action
  has height zero. The seven closed markings' finite check is separate;
  this theorem does not choose or formally classify all their unit words.

The lower bound uses a known charged shear
`(u,v) ↦ (u,xv+yu)` and the known signed inverse scalar, transporting the
trace graph to the identity graph. Its degree at twist `2F-P` is exactly
`-d log 2`. This avoids formalizing general quantitative defects.
For the minimum divisor, the neutral conjugator transfers a proposed
morphism of A to its inverse, the two compositions force zero negative-part
degree, and the same scalar contraction forces the remaining prime charge.
Sufficiency is exactly the native volume Lipschitz bound, including
degree-null positive differences. The upper height bound is the independent
swap-and-sum insight of Claude's Stage 9, in the shorter native
submodularity form.

**Verification scope.** All 23 native source modules in the import cone
were compiled in an isolated targeted project. Each source was verified
byte-for-byte against the pinned base `9924a353...`; only the three
`import Mathlib` headers were replaced by a sufficient list of pinned
Mathlib imports. No declarations, proof bodies, model fields or axioms
were replaced; this is no longer the Large prefix probe. The actual
native `FirstWorld`, `Lin.Map.Mor`, `Degrees`, `Large` and all supporting
theorems were compiled. Both new modules and the entire arithmetic chain
were then compiled with Lean 4.34.1, `autoImplicit=false`. See
`native_large_full_body.log`, `native_graph_transport.log`,
`native_firstworld_height.log`. The two top-level native theorems depend
only on `propext`, `Classical.choice`, and `Quot.sound` as printed by Lean.
The FirstWorld model is an explicit parameter; we do **not** establish or
recheck its existence. The original, unchanged umbrella-import build and
independent reproduction by another reader remain the release-review gate.

Reproduce with the isolated targeted project and pinned dependencies from
Stages 8–10 (not the prefix-probe .oleans). The checkout must contain the
pinned commit object (fetch it if using a shallow clone):

```sh
python3 Arithmon/ChargedOctonions/prepare_native_targeted_probe.py "$CHECKOUT" "$PWD"
lake exe cache get Mathlib.Tactic Mathlib.NumberTheory.NumberField.House \
  Mathlib.NumberTheory.NumberField.Completion.FinitePlace \
  Mathlib.NumberTheory.Padics.HeightOneSpectrum \
  Mathlib.MeasureTheory.Measure.Haar.Unique Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar \
  Mathlib.MeasureTheory.Function.L2Space Mathlib.Topology.Maps.Proper.CompactlyGenerated \
  Mathlib.Topology.MetricSpace.IsometricSMul Mathlib.LinearAlgebra.Finsupp.LinearCombination \
  Mathlib.LinearAlgebra.Matrix.Adjugate Mathlib.Data.Matrix.Block \
  Mathlib.LinearAlgebra.Matrix.Reindex Mathlib.Analysis.SpecialFunctions.ExpDeriv \
  Mathlib.Topology.Algebra.Group.OpenMapping
lean -DautoImplicit=false -o ArithmonNativeImports.olean ArithmonNativeImports.lean
while read -r m; do
  f=${m//./\/}
  lean -DautoImplicit=false -Dlinter.all=false -o "$f.olean" "$f.lean" || exit 1
done < native-order.txt
# After building the arithmetic modules (Stages 8-10):
for m in NativeLargeBridge NativeGraphTransport NativeFirstWorldHeight; do
  lean -DautoImplicit=false -o Arithmon/ChargedOctonions/$m.olean \
    Arithmon/ChargedOctonions/$m.lean || exit 1
done
```

All generated native copies live only in the isolated verification project;
no upstream core file is modified in this branch.
