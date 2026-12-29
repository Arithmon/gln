import Arithmon.ChargedOctonions.WitnessPowerResidue
import Arithmon.ChargedOctonions.BezoutExtraction
import Mathlib.Tactic.Ring

/-! Fixed odd row minor, perfect Gram and direct left-inverse existence for
all positive powers of each actual marked matrix. No height or archimedean
coefficient bound is silently included in this stage. -/
namespace Arithmon.ChargedOctonions.ActualExtraction
open FiniteCertificate MatrixWitness WitnessPowerResidue PowerResidue BezoutExtraction
open Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 100000

structure Selection where
  w : Witness
  rows : Fin 4 → Fin 8
  cols : Fin 4 → Fin 8

def P (s : Selection) : Matrix (Fin 4) (Fin 8) ℤ :=
  fun i j => if s.rows i = j then 1 else 0
def V (s : Selection) : Matrix (Fin 8) (Fin 4) ℤ :=
  fun i j => if i = s.cols j then 1 else 0
def G (w : Witness) : Matrix (Fin 8) (Fin 8) ℤ :=
  fun i j => dot (row (cases.getD w.marking case0).basis i.val)
    (row (cases.getD w.marking case0).basis j.val) / 2
def Ginv (w : Witness) : Matrix (Fin 8) (Fin 8) ℤ :=
  fun i j => ent (cases.getD w.marking case0).gramInv i.val j.val

def selections : List Selection := [⟨w0, ![0, 4, 5, 6], ![0, 1, 2, 4]⟩,
  ⟨w3, ![0, 3, 5, 6], ![0, 1, 2, 3]⟩,
  ⟨w4, ![0, 3, 5, 6], ![0, 1, 2, 4]⟩,
  ⟨w7, ![0, 2, 4, 6], ![0, 1, 2, 4]⟩,
  ⟨w8, ![0, 1, 4, 5], ![0, 1, 2, 4]⟩,
  ⟨w9, ![0, 4, 5, 6], ![0, 1, 2, 4]⟩,
  ⟨w10, ![0, 4, 5, 6], ![0, 1, 2, 4]⟩,
  ⟨w11, ![0, 1, 4, 5], ![0, 1, 2, 4]⟩,
  ⟨w12, ![0, 2, 4, 6], ![0, 1, 2, 4]⟩,
  ⟨w14, ![0, 4, 5, 6], ![0, 1, 2, 4]⟩,
  ⟨w15, ![0, 1, 4, 5], ![0, 1, 2, 4]⟩,
  ⟨w16, ![0, 1, 4, 5], ![0, 1, 2, 4]⟩,
  ⟨w17, ![0, 4, 5, 6], ![0, 1, 2, 4]⟩,
  ⟨w18, ![0, 4, 5, 6], ![0, 1, 2, 4]⟩,
  ⟨w19, ![0, 1, 4, 5], ![0, 1, 2, 4]⟩,
  ⟨w20, ![0, 1, 4, 5], ![0, 1, 2, 4]⟩,
  ⟨w21, ![0, 4, 5, 6], ![0, 1, 2, 4]⟩,
  ⟨w23, ![0, 2, 4, 6], ![0, 1, 2, 4]⟩,
  ⟨w24, ![0, 1, 4, 5], ![0, 1, 2, 5]⟩,
  ⟨w25, ![0, 4, 5, 6], ![0, 1, 2, 5]⟩,
  ⟨w26, ![0, 4, 5, 6], ![0, 1, 2, 5]⟩,
  ⟨w27, ![0, 1, 4, 5], ![0, 1, 2, 5]⟩,
  ⟨w28, ![0, 2, 4, 6], ![0, 1, 2, 5]⟩]

theorem coverage : selections.map Selection.w = witnesses := rfl

def checkSelection (s : Selection) : Bool :=
  decide ((V s)ᵀ * V s = 1) &&
  decide (((P s * (matrix s.w * V s)).det : ZMod 2) = 1)

def checkGram (w : Witness) : Bool :=
  decide (G w * Ginv w = 1) &&
  decide ((matrix w)ᵀ * G w * matrix w = (denom w * denom w) • G w)

theorem allSelections : selections.all checkSelection = true := by decide
theorem allGram : witnesses.all checkGram = true := by decide

theorem selection_of_mem {s : Selection} (hs : s ∈ selections) :
    (V s)ᵀ * V s = 1 ∧ (((P s * (matrix s.w * V s)).det : ZMod 2) = 1) := by
  have h := List.all_eq_true.mp allSelections s hs
  simpa [checkSelection, Bool.and_eq_true, decide_eq_true_eq] using h

theorem gram_of_mem {w : Witness} (hw : w ∈ witnesses) :
    G w * Ginv w = 1 ∧ (matrix w)ᵀ * G w * matrix w = (denom w * denom w) • G w := by
  have h := List.all_eq_true.mp allGram w hw
  simpa [checkGram, Bool.and_eq_true, decide_eq_true_eq] using h

theorem det_square {w : Witness} (hw : w ∈ witnesses) :
    (matrix w).det * (matrix w).det = (denom w) ^ 16 := by
  obtain ⟨hInv, hGram⟩ := gram_of_mem hw
  have hE := congrArg Matrix.det hInv
  rw [Matrix.det_mul, Matrix.det_one] at hE
  have hne : (G w).det ≠ 0 := by
    intro z
    rw [z, zero_mul] at hE
    exact zero_ne_one hE
  have h := congrArg Matrix.det hGram
  simp only [Matrix.det_mul, Matrix.det_transpose, Matrix.det_smul, Fintype.card_fin] at h
  have h' : ((matrix w).det * (matrix w).det) * (G w).det = (denom w) ^ 16 * (G w).det := by
    calc
      _ = (matrix w).det * (G w).det * (matrix w).det := by ring
      _ = (denom w * denom w)^8 * (G w).det := h
      _ = _ := by ring
  exact mul_right_cancel₀ hne h'

theorem power_det_square {w : Witness} (hw : w ∈ witnesses) (m : ℕ) :
    (matrix w ^ m).det * (matrix w ^ m).det = 2 ^ (w.d * 16 * m) := by
  simp only [Matrix.det_pow]
  rw [← mul_pow, det_square hw]
  unfold denom
  rw [← pow_mul, ← pow_mul]
  simp [Nat.mul_assoc]

theorem fixed_minor_odd {s : Selection} (hs : s ∈ selections) (m : ℕ) :
    Odd (P s * (matrix s.w ^ (m+1) * V s)).det := by
  have hw : s.w ∈ witnesses := by
    rw [← coverage]
    exact List.mem_map.mpr ⟨s, hs, rfl⟩
  have h := actual_witness_all_powers hw m
  have heq : (P s * (matrix s.w ^ (m+1) * V s)).map (Int.castRingHom (ZMod 2)) =
      (P s * (matrix s.w * V s)).map (Int.castRingHom (ZMod 2)) := by
    simp only [Matrix.map_mul]
    rw [show (matrix s.w ^ (m+1)).map (Int.castRingHom (ZMod 2)) =
      (matrix s.w).map (Int.castRingHom (ZMod 2)) from h]
  apply ZMod.intCast_eq_one_iff_odd.mp
  calc
    _ = ((P s * (matrix s.w ^ (m+1) * V s)).map (Int.castRingHom (ZMod 2))).det :=
      (Int.castRingHom (ZMod 2)).map_det _
    _ = ((P s * (matrix s.w * V s)).map (Int.castRingHom (ZMod 2))).det := by rw [heq]
    _ = ((P s * (matrix s.w * V s)).det : ZMod 2) :=
      ((Int.castRingHom (ZMod 2)).map_det _).symm
    _ = 1 := (selection_of_mem hs).2

/-- All 23 fixed column selections admit an integer left inverse at EVERY
positive power. The explicit archimedean bound still belongs to the paper proof. -/
theorem actual_power_left_inverse {s : Selection} (hs : s ∈ selections) (m : ℕ) :
    ∃ U : Matrix (Fin 4) (Fin 8) ℤ, U * (matrix s.w ^ (m+1) * V s) = 1 := by
  have hw : s.w ∈ witnesses := by
    rw [← coverage]
    exact List.mem_map.mpr ⟨s, hs, rfl⟩
  exact left_inverse_of_odd_minor_det_square _ _ _ _
    (selection_of_mem hs).1 (fixed_minor_odd hs m) (power_det_square hw (m+1))

#print axioms allSelections
#print axioms allGram
#print axioms actual_power_left_inverse
end Arithmon.ChargedOctonions.ActualExtraction
