import Lean

/-!
Stage 9 — abstract skeleton of the swap-and-sum upper bound `2 * ht(G_f) ≤ ddeg P`.

Core Lean only (no Mathlib, no native GLn import). Like `DefectLogic.lean`, this
file does NOT instantiate the native model: every native fact enters as an
explicit premise, named after the `Degrees` axiom it has to come from. The
theorems below only certify that the stated inequalities imply the conclusion.

Native obligations that remain OPEN (ordinary mathematics in HALF_HEIGHT.md,
not compiled against GaussianFoundations):
* the two `exact` applications (sum map and sign-flipped projection), the
  coordinate-swap `exact`, `vol_prod`/`ht_prod`, `vol_add` with rank one,
  `vol_zero`, `vol_bot`, `ht_nonneg` and closure of `Bdl`;
* `IsMorphism f P` and `IsMorphism f⁻¹ P` for the actual witnesses.
  `TraceArchBound.factorial_bounds` supplies the coefficient estimates, but the
  passage `Admissible`/`SizeLe` → `mat_morphism` is not compiled.

The carrier `α` is any linearly ordered field in the sense of `Lean.Grind`
(the intended instance is ℝ).
-/
namespace Arithmon.ChargedOctonions.HalfHeight
open Lean.Grind

variable {α : Type} [Field α] [LE α] [LT α] [Std.LawfulOrderLT α] [Std.IsLinearOrder α]
  [OrderedRing α]

/-- The real numbers that occur in the swap-and-sum argument for one additive
automorphism `f` with graph `G_f` and one divisor `P ≥ 0`, together with the
inequalities the native model has to supply. -/
structure SwapSum (α : Type) [Field α] [LE α] where
  /-- `ht(G_f)`. -/
  h : α
  /-- `ddeg P`. -/
  c : α
  /-- `deg_{(0,P)}(G_f)`. -/
  dFwd : α
  /-- `deg_{(0,P)}(G_{f⁻¹})`. -/
  dInv : α
  /-- `deg_{(P,0)}(G_f)`. -/
  dBwd : α
  /-- Degree of `G_f × G_f` at twists `(0,P,P,0)`. -/
  dX : α
  /-- Degree, at the same twists, of the antidiagonal kernel `{(x, f x, -x, -f x)}`. -/
  dK : α
  /-- Degree of the bottom object (at any twist). -/
  dBot : α
  /-- `IsMorphism f P`. -/
  morph : 0 ≤ dFwd
  /-- `IsMorphism f⁻¹ P`. -/
  morph_inv : 0 ≤ dInv
  /-- `vol_bot` and `ht_nonneg`. -/
  bot_le : dBot ≤ 0
  /-- `exact` for the coordinate swap, integral from `(0,P)` to `(P,0)`, injective. -/
  swap : dInv ≤ dBot + dBwd
  /-- `vol_prod` and `ht_prod`. -/
  prod : dX = dFwd + dBwd
  /-- `exact` for the sum map `(x₁+x₂, y₁+y₂)` into twists `(P,P)` (integral because
  `0 ≤ P`), whose image is `G_f`; `vol_add`, `vol_zero` and `rank G_f = 1` give the
  image degree `c - h`. -/
  sum : dX ≤ dK + (c - h)
  /-- `exact` for the projection `(x₁, -y₂)` into twists `(0,0)`, injective on the
  kernel with image `G_f`; `vol_zero` gives the image degree `-h`. -/
  proj : dK ≤ dBot + (0 - h)

/-- The backward degree is nonnegative: the inverse is a morphism at the same twist. -/
theorem backward_nonneg (S : SwapSum α) : 0 ≤ S.dBwd := by
  have h1 := S.morph_inv; have h2 := S.swap; have h3 := S.bot_le
  grind

/-- **Generic half-height upper bound.** If `f` and `f⁻¹` are both morphisms at the
same twist `P ≥ 0`, then `2 * ht(G_f) ≤ ddeg P`. -/
theorem two_ht_le (S : SwapSum α) : 2 * S.h ≤ S.c := by
  have h1 := S.morph; have h2 := S.morph_inv; have h3 := S.bot_le; have h4 := S.swap
  have h5 := S.prod; have h6 := S.sum; have h7 := S.proj
  grind

/-- **Saturation.** If moreover `ddeg P ≤ 2 * ht(G_f)`, every inequality in the
argument is an equality: both degrees `deg_{(0,P)}(G_f)` and `deg_{(P,0)}(G_f)`
vanish, as do the inverse degree and the bottom degree, and the antidiagonal
kernel has degree exactly `-ht(G_f)`. -/
theorem saturation (S : SwapSum α) (hlow : S.c ≤ 2 * S.h) :
    2 * S.h = S.c ∧ S.dFwd = 0 ∧ S.dBwd = 0 ∧ S.dInv = 0 ∧ S.dX = 0 ∧
      S.dK = 0 - S.h ∧ S.dBot = 0 := by
  have h1 := S.morph; have h2 := S.morph_inv; have h3 := S.bot_le; have h4 := S.swap
  have h5 := S.prod; have h6 := S.sum; have h7 := S.proj
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> grind

/-- At zero twist the coordinate swap is integral in both directions, so the graph
of the inverse has the same height. No conjugator `J` is needed for this. -/
theorem inverse_height_eq {h hInv dBot : α} (hbot : dBot ≤ 0)
    (swap_fwd : 0 - h ≤ dBot + (0 - hInv)) (swap_bwd : 0 - hInv ≤ dBot + (0 - h)) :
    hInv = h := by
  grind

/-- Lower bound at zero twist from the additive law and a calibrated sum: if
`f + f⁻¹` has graph height `t = ddeg P` (TRACE_HEIGHT.md §1 for the reduced
trace), then `ddeg P ≤ 2 * ht(G_f)`. -/
theorem two_ht_ge {h hInv c t : α} (hsym : hInv = h) (hcal : t = c)
    (hadd : t ≤ h + hInv) : c ≤ 2 * h := by
  grind

/-- **Exact half height**, conditional on all the listed native premises. -/
theorem half_height_exact (S : SwapSum α) {hInv t : α}
    (swap_fwd : 0 - S.h ≤ S.dBot + (0 - hInv)) (swap_bwd : 0 - hInv ≤ S.dBot + (0 - S.h))
    (hcal : t = S.c) (hadd : t ≤ S.h + hInv) :
    2 * S.h = S.c := by
  have hsym := inverse_height_eq S.bot_le swap_fwd swap_bwd
  exact (saturation S (two_ht_ge hsym hcal hadd)).1

/-- The premises are jointly satisfiable, at the saturated values of the 2-adic
lattice replay (`replay/gln_half_height_audit.py`, normalized to `ddeg P = 2`). -/
def saturatedSample : SwapSum Rat where
  h := 1
  c := 2
  dFwd := 0
  dInv := 0
  dBwd := 0
  dX := 0
  dK := -1
  dBot := 0
  morph := by grind
  morph_inv := by grind
  bot_le := by grind
  swap := by grind
  prod := by grind
  sum := by grind
  proj := by grind

#print axioms saturatedSample
#print axioms backward_nonneg
#print axioms two_ht_le
#print axioms saturation
#print axioms inverse_height_eq
#print axioms two_ht_ge
#print axioms half_height_exact

end Arithmon.ChargedOctonions.HalfHeight
