import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.RingTheory.Coprime.Lemmas

/-!
The integral left-inverse identity used in the rank-half extraction, and the
determinant consequence of the invariant Gram form. These algebraic lemmas
do not assume that a suitable Bezout family has already been constructed.
-/
namespace Arithmon.ChargedOctonions.BezoutExtraction
open Matrix
open scoped BigOperators

variable {ι κ J : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ] [Fintype J]

omit [DecidableEq ι] in
/-- Given a Bezout combination of square minors, obtain an integral left inverse
by summing adjugate-selector products. The selectors are explicit matrices. -/
theorem left_inverse_of_bezout
    (C : Matrix ι κ ℤ) (P : J → Matrix κ ι ℤ) (z : J → ℤ)
    (h : ∑ j : J, z j * (P j * C).det = 1) :
    (∑ j : J, z j • ((P j * C).adjugate * P j)) * C = (1 : Matrix κ κ ℤ) := by
  calc
    (∑ j : J, z j • ((P j * C).adjugate * P j)) * C
        = ∑ j : J, z j • ((P j * C).adjugate * (P j * C)) := by
          rw [Matrix.sum_mul]
          apply Finset.sum_congr rfl
          intro j _
          rw [Matrix.smul_mul, Matrix.mul_assoc]
    _ = ∑ j : J, (z j * (P j * C).det) • (1 : Matrix κ κ ℤ) := by
          simp only [Matrix.adjugate_mul, smul_smul]
    _ = (1 : Matrix κ κ ℤ) := by
          rw [← Finset.sum_smul, h, one_smul]

/-- The determinant's square is fixed by the unimodular Gram identity.
For the marked matrices z=2^d, so this is a pure power of two; no sign choice
or real approximation is used in this lemma. -/
theorem determinant_square_of_gram
    (X G : Matrix κ κ ℤ) (z : ℤ) (hG : G.det = 1)
    (h : Xᵀ * G * X = (z*z) • G) :
    X.det * X.det = z ^ (2 * Fintype.card κ) := by
  have hd := congrArg Matrix.det h
  simp only [Matrix.det_mul, Matrix.det_transpose, Matrix.det_smul, hG, mul_one] at hd
  calc
    X.det * X.det = (z*z) ^ Fintype.card κ := hd
    _ = z ^ (2 * Fintype.card κ) := by rw [← pow_two, ← pow_mul]


/-- A simpler two-coefficient construction: an odd minor and the full dyadic
determinant already provide coprime multiples of the identity. No general
Smith normal form or all-minors gcd theorem is needed for existence. -/
theorem left_inverse_of_odd_minor
    (M : Matrix ι ι ℤ) (V : Matrix ι κ ℤ) (P : Matrix κ ι ℤ) (k : ℕ)
    (hV : Vᵀ * V = 1)
    (hOdd : Odd (P * (M * V)).det)
    (hDet : M.det = 2^k) :
    ∃ U : Matrix κ ι ℤ, U * (M * V) = 1 := by
  let b := (P * (M * V)).det
  have hc : IsCoprime b (2^k : ℤ) := hOdd.isCoprime_two.pow_right
  obtain ⟨x, y, hxy⟩ := hc
  let U₁ := (P * (M * V)).adjugate * P
  let U₂ := Vᵀ * M.adjugate
  have h₁ : U₁ * (M * V) = b • (1 : Matrix κ κ ℤ) := by
    dsimp [U₁, b]
    rw [Matrix.mul_assoc, Matrix.adjugate_mul]
  have h₂ : U₂ * (M * V) = (2^k : ℤ) • (1 : Matrix κ κ ℤ) := by
    dsimp [U₂]
    calc
      (Vᵀ * M.adjugate) * (M * V) = Vᵀ * ((M.adjugate * M) * V) := by
        simp only [Matrix.mul_assoc]
      _ = (2^k : ℤ) • (1 : Matrix κ κ ℤ) := by
        rw [Matrix.adjugate_mul, hDet, Matrix.smul_mul, Matrix.one_mul, Matrix.mul_smul, hV]
  refine ⟨x • U₁ + y • U₂, ?_⟩
  rw [Matrix.add_mul, Matrix.smul_mul, Matrix.smul_mul, h₁, h₂,
    smul_smul, smul_smul, ← add_smul, hxy, one_smul]


/-- Same argument with a certified determinant square rather than a sign.
An odd minor is coprime to a determinant whose square is a pure power of 2. -/
theorem left_inverse_of_odd_minor_det_square
    (M : Matrix ι ι ℤ) (V : Matrix ι κ ℤ) (P : Matrix κ ι ℤ) (k : ℕ)
    (hV : Vᵀ * V = 1)
    (hOdd : Odd (P * (M * V)).det)
    (hDet : M.det * M.det = 2^k) :
    ∃ U : Matrix κ ι ℤ, U * (M * V) = 1 := by
  let b := (P * (M * V)).det
  have hc' : IsCoprime b (M.det * M.det) := by
    rw [hDet]
    exact hOdd.isCoprime_two.pow_right
  have hc : IsCoprime b M.det := hc'.of_mul_right_left
  obtain ⟨x, y, hxy⟩ := hc
  let U₁ := (P * (M * V)).adjugate * P
  let U₂ := Vᵀ * M.adjugate
  have h₁ : U₁ * (M * V) = b • (1 : Matrix κ κ ℤ) := by
    dsimp [U₁, b]
    rw [Matrix.mul_assoc, Matrix.adjugate_mul]
  have h₂ : U₂ * (M * V) = M.det • (1 : Matrix κ κ ℤ) := by
    dsimp [U₂]
    calc
      (Vᵀ * M.adjugate) * (M * V) = Vᵀ * ((M.adjugate * M) * V) := by
        simp only [Matrix.mul_assoc]
      _ = M.det • (1 : Matrix κ κ ℤ) := by
        rw [Matrix.adjugate_mul, Matrix.smul_mul, Matrix.one_mul, Matrix.mul_smul, hV]
  refine ⟨x • U₁ + y • U₂, ?_⟩
  rw [Matrix.add_mul, Matrix.smul_mul, Matrix.smul_mul, h₁, h₂,
    smul_smul, smul_smul, ← add_smul, hxy, one_smul]

#print axioms left_inverse_of_odd_minor_det_square

#print axioms left_inverse_of_odd_minor

#print axioms left_inverse_of_bezout
#print axioms determinant_square_of_gram
end Arithmon.ChargedOctonions.BezoutExtraction
