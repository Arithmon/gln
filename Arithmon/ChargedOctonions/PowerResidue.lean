import Mathlib.Data.Matrix.Basic
import Mathlib.Data.ZMod.Basic

/-! All-power stabilisation of the mod-two input to the half-rank proof.
The statement is independent of the model and does not assume a finite test
of powers implies all powers. -/
namespace Arithmon.ChargedOctonions.PowerResidue

theorem idempotent_pow_succ {M : Type*} [Monoid M] (x : M) (h : x * x = x) (m : ℕ) :
    x ^ (m + 1) = x := by
  induction m with
  | zero => simp
  | succ m ih => rw [pow_succ, ih, h]

variable {r : ℕ}

abbrev red (X : Matrix (Fin r) (Fin r) ℤ) : Matrix (Fin r) (Fin r) (ZMod 2) :=
  X.map (Int.castRingHom (ZMod 2))

/-- The integral quadratic recurrence reduces to an idempotent at 2. -/
theorem residue_idempotent (X : Matrix (Fin r) (Fin r) ℤ) (u z : ℤ)
    (hu : (u : ZMod 2) = 1) (hz : (z : ZMod 2) = 0)
    (h : X * X = u • X - (z*z) • (1 : Matrix (Fin r) (Fin r) ℤ)) :
    red X * red X = red X := by
  let f : Matrix (Fin r) (Fin r) ℤ →+* Matrix (Fin r) (Fin r) (ZMod 2) :=
    (Int.castRingHom (ZMod 2)).mapMatrix
  have hh := congrArg f h
  rw [map_mul, map_sub, map_zsmul, map_zsmul, map_one] at hh
  change f X * f X = f X
  rw [hh]
  ext i j
  change u • (f X i j) - (z*z) • ((1 : Matrix (Fin r) (Fin r) (ZMod 2)) i j) = f X i j
  simp [zsmul_eq_mul, hu, hz]

theorem residue_all_powers (X : Matrix (Fin r) (Fin r) ℤ) (u z : ℤ)
    (hu : (u : ZMod 2) = 1) (hz : (z : ZMod 2) = 0)
    (h : X * X = u • X - (z*z) • (1 : Matrix (Fin r) (Fin r) ℤ)) (m : ℕ) :
    red (X ^ (m+1)) = red X := by
  change (X ^ (m+1)).map (Int.castRingHom (ZMod 2)) = red X
  rw [Matrix.map_pow]
  exact idempotent_pow_succ (red X) (residue_idempotent X u z hu hz h) m

#print axioms residue_all_powers
end Arithmon.ChargedOctonions.PowerResidue
