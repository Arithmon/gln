# Stage 9 — Exact half height by swap and sum

Date: 2026-12-29. Historical swap-and-sum proof against the same Degrees axioms as PROOF.md. Its abstract skeleton is kernel-checked in HalfHeight.lean; the alternative native submodularity proof is formalized in [NativeGraphTransport.lean](NativeGraphTransport.lean) (half_upper).
Source: constantterm/gln `Challenge.lean` at commit
9924a353b78b2920c20fdf585ae0e302d6206451; line numbers below refer to that file.

Provenance: the upper bound was proposed in an AI-assisted review of this branch
(Claude, 2026-12-29) and has been independently reviewed by another AI assistant (Dot, 2026-12-30), but has not yet been checked independently by a human reader.

## Result

**Lemma (swap and sum).** Work in a `Lin` with `Ranked` and `Degrees`. Let f be an
additive automorphism of M and P a divisor with P >= 0. If

    IsMorphism(f, P)   and   IsMorphism(f^-1, P),

then

    2 ht(G_f) <= ddeg(P),        ht(G_(f^-1)) = ht(G_f).

Nothing about octonions, matrices or `FirstWorld` enters. The graph of an
automorphism has rank one automatically (PROOF.md §1), which is the only way the
rank appears.

**Corollary (actual witnesses, conditional).** Let f be the action of the v0.7
amplified sequence of one of the 23 nonclosed markings, c = d log 2 and
P = c div(2). *If* f and f^-1 are morphisms at P (see §3 for what is and is not
established), then together with the trace lower bound of TRACE_HEIGHT.md §3

    ht(G_f) = c/2 = (d/2) log 2.

| marking class | count | ht(G_f) |
|---|---|---|
| closed (d = 0) | 7 | 0 |
| nonclosed, d = 1 | 15 | (1/2) log 2 |
| nonclosed, d = 2 | 8 | log 2 |

The three values are distinct, so on these witnesses the graph height alone
separates the three classes. This replaces the interval
(d/2) log 2 <= ht(G_f) <= d log 2 of PROOF.md and TRACE_HEIGHT.md, whose upper end
came from the volume Lipschitz theorem (11367) and is not sharp.

## 1. Proof of the lemma

Write h = ht(G_f), g = f^-1, and deg_D(X) = vol(D, X) - ht(X). All objects below
are Bdl by closure of the class (10443) under product, intersection, map and comap.

**Bottom.** deg_D(bot) <= 0 for every twist D: `vol_bot` (10615) and `ht_nonneg`
(10610). Only this inequality is used, not ht(bot) = 0.

**Step 1, swap.** IsMorphism(g, P) gives a Bdl graph G_g with
deg_(0,P)(G_g) >= 0 (14887). The coordinate swap sends G_g onto G_f, is injective,
and is integral from twists (0,P) to (P,0) by the support criterion (10600):
each output coordinate reads one input coordinate of the same twist. `exact`
(10620) with kernel bot gives

    0 <= deg_(0,P)(G_g) <= deg_(P,0)(G_f).

At zero twist the swap is integral in both directions, so
-ht(G_g) <= -ht(G_f) and conversely: ht(G_g) = h. No conjugator J is needed here.

**Step 2, product.** Let X = G_f x G_f with coordinates (x1, y1, x2, y2) and twists
(0, P, P, 0). By `vol_prod` (10617) and `ht_prod` (10612),

    deg X = deg_(0,P)(G_f) + deg_(P,0)(G_f) >= 0.

**Step 3, sum.** Let sigma(x1, y1, x2, y2) = (x1 + x2, y1 + y2), with target twists
(P, P). It is integral because 0 <= P: coordinates of twist 0 or P map into
twist P. Its image on X is G_f (f is additive), and its kernel in X is

    K = { (x, f x, -x, -f x) }.

By `vol_add` (10616), `vol_zero` (10614) and rank one,
deg_(P,P)(G_f) = ddeg(P) - h. `exact` gives

    deg X <= deg K + ddeg(P) - h.

**Step 4, projection.** Let pi(x1, y1, x2, y2) = (x1, -y2), with target twists
(0, 0). Both coordinates it reads have twist 0, so it is integral. It is injective
on K with image G_f at zero twist, of degree -h. `exact` gives

    deg K <= deg(bot) - h <= -h.

**Conclusion.** 0 <= deg X <= deg K + ddeg(P) - h <= ddeg(P) - 2h.

The axioms used are `exact`, `vol_add`, `vol_zero`, `vol_prod`, `ht_prod`,
`vol_bot`, `ht_nonneg` and Bdl closure. Neither `vol_diagonal` nor the Lipschitz
theorem (11367) is needed.

## 1a. Shorter native route (independent review)

The pinned native [`Slopes/Degree.lean`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Slopes/Degree.lean#L176-L189) already proves `deg_sup_sup` and `vol_sup_add_inf`. Set the two twists on the *same* Bdl graph G to D=(0,P) and E=(P,0). Because P≥0, D∨E=(P,P) and D∧E=(0,0). Both the join and meet of G with itself equal G. Applying `deg_sup_sup` therefore gives directly

    deg_D(G) + deg_E(G) <= deg_(P,P)(G) + deg_(0,0)(G)
                          = ddeg(P) - 2 ht(G).

The coordinate swap `deg_reindex` still transports the inverse morphism to the backward twist. Together the two morphism inequalities give the upper bound. This avoids constructing X and K in Lean; the original argument above remains an independent derivation (and proves the kernel saturation). In fact `deg_le_map` applied to the integral injective projection on the input coordinate shows that the forward degree of any total graph morphism at (0,P) is zero, independently of half-height saturation. The inverse projection gives the same backward conclusion for an automorphism. The zero-twist graph height is invariant under exchange via `deg_reindex`.

This is a source-level simplification, not a new compiled native theorem. The abstract `HalfHeight.lean` remains the supplied swap-and-sum certificate. 

## 2. Remarks on the hypothesis

**Different twists.** If f is a morphism at P and f^-1 at P', both >= 0, twist
monotonicity (PROOF.md §1) makes both morphisms at P join P', so
2 ht(G_f) <= ddeg(P join P').

**P >= 0 is needed**, for the integrality of sigma.

**Sharpness on the dyadic scalar.** For the scalar S of PROOF.md §2, S is a
morphism at P - Q and S^-1 at Q - P, with P meet Q = 0. Both are below
P join Q = P + Q, so the lemma gives 2 ht(G_S) <= ddeg(P + Q) = 2c. This agrees
with the calibration ht(G_S) = c: the lemma is also saturated there.

## 3. Instantiation on the actual witnesses, and its status

Three inputs are needed for the corollary.

1. **IsMorphism(f, P) and IsMorphism(f^-1, P).** By `mat_morphism` (14893) these
   follow from SizeLe(a, P) and SizeLe(a^-1, P) (14583), and f^-1 is the action of
   a^-1 by the ring map and `mat_congr` (14892).
   *Established in Lean:* the coefficient estimates. `TraceArchBound.factorial_bounds`
   proves, for both A^(n!) and B^(n!) = A^(-n!) in the factorial block form, a
   uniform rational archimedean bound and denominators 2^(d n!);
   `RationalTraceBridge.factorial_products` gives A^(n!) B^(n!) = 1.
   *Not established in Lean:* the interpretation of `Spot.abs` on these entries,
   membership in `Large` (`Admissible`, 14581), the two `SizeLe` statements, and
   any native `IsMorphism`. The passage is ordinary arithmetic, but it is not
   compiled and must not be reported as a Lean result.
2. **The lemma of §1 in the native model.** Ordinary mathematics only.
   `HalfHeight.lean` checks the final inequality manipulation with the `exact`
   applications as premises; it does not derive them from `Degrees`.
3. **The lower bound c <= 2h.** TRACE_HEIGHT.md §§1 and 3: the reduced-trace
   scalar f + g has exact graph height c, and the additive law at zero twist gives
   c <= ht(G_f) + ht(G_g). By Step 1 the right side is 2h. For this zero-twist
   statement the swap replaces the static conjugator J.

J is **still used by the existing proof** of the minimum-divisor theorem: equality of the defects
of f and f^-1 at an arbitrary twist E (TRACE_HEIGHT.md §2) does not follow from the
swap, which exchanges the two coordinates and hence turns (0, E) into (E, 0).

## 4. Saturation

With c <= 2h and 2h <= c, every inequality of §1 is an equality at P = c div(2):

    deg_(0,P)(G_f) = 0,     deg_(P,0)(G_f) = 0,     deg_(0,P)(G_g) = 0,
    deg X = 0,              deg K = -c/2,           deg(bot) = 0.

Both degrees of the graph, forward and backward, are therefore saturated at the
minimal divisor, and the antidiagonal kernel K carries the whole height. The
additive law is saturated as well:

    ht(G_(f+g)) = c = ht(G_f) + ht(G_g).

`HalfHeight.saturation` records the first block as a consequence of the premises.

## 5. What changes elsewhere, and what does not

* PROOF.md and TRACE_HEIGHT.md: the interval for ht(G_f) becomes the exact value
  c/2, and the sentence that height alone does not separate d = 1 from d = 2 is
  withdrawn. The sharpened statement is conditional on input 1 of §3, exactly as
  the earlier upper bound was.
* Unchanged: the minimum-divisor theorem IsMorphism(f, E) iff E >= P on the finite
  prime-divisor span, the scalar calibrations, the rank-four extraction, and all
  finite and all-power Lean results of Stages 2 to 8.
* Still not claimed: an identification of the static signed tensor with a native
  `Lin.Sub`, of this height with ATG P_v, or any native graph-height theorem
  compiled in Lean.

## 6. Reproduction

Abstract skeleton, pinned Lean 4.34.1, no Mathlib and no native import:

    lean Arithmon/ChargedOctonions/HalfHeight.lean

Output in [half_height.log](half_height.log): `two_ht_le` (the lemma),
`saturation`, `inverse_height_eq`, `two_ht_ge`, `half_height_exact`, and
`saturatedSample`, which shows the premises are jointly satisfiable. All depend
only on `propext`, `Classical.choice`, `Quot.sound`. The carrier is any linearly
ordered field in the sense of `Lean.Grind`; instantiating it at the reals of the
native model is part of the open native work.

Toy-model replay, standard library only:

    cd Arithmon/ChargedOctonions/replay
    python3 gln_half_height_audit.py

For the 23 nonclosed witnesses and m = 1..12, 24 (299 powers; 195 at d = 1, 104 at
d = 2) it computes exact 2-adic lattice degrees of
{ x in 2^-s Z_2^8 : A^m x in 2^-t Z_2^8 } and checks every premise of
`HalfHeight.SwapSum`, their saturation, 2 ht = ddeg(P) and ht(G_f) = ht(G_(f^-1)).
Negative controls: the twist P - 1 fails in both directions for all 299 powers,
and the 7 closed markings have height 0. This lattice computation is a
consistency check on the actual matrices; it is not a `FirstWorld` model and
proves nothing about the native degrees.
