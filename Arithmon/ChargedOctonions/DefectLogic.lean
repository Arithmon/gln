import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith

/-!
Kernel-level arithmetic skeleton of the v0.8 proof. This does not replace
GaussianFoundations: the premises are deliberately explicit. In particular
the defect laws (from Degrees.exact), coordinate calibration (from
vol_diagonal and disjoint prime divisors), and determinant witness must
subsequently be connected to the native model.
-/
namespace Arithmon.ChargedOctonions.DefectLogic

variable {R : Type} [Mul R] [Add R] [One R]
variable {Spot : Type}

abbrev Twist (Spot : Type) := Spot → ℝ

def addTw (D E : Twist Spot) : Twist Spot := fun p => D p + E p
def joinTw (D E : Twist Spot) : Twist Spot := fun p => max (D p) (E p)
def zeroTw : Twist Spot := fun _ => 0

@[simp] theorem add_zeroTw (D : Twist Spot) : addTw D zeroTw = D := by
  funext p; simp [addTw, zeroTw]
@[simp] theorem zeroTw_add (D : Twist Spot) : addTw zeroTw D = D := by
  funext p; simp [addTw, zeroTw]
@[simp] theorem join_self (D : Twist Spot) : joinTw D D = D := by
  funext p; simp [joinTw]

structure Calculus (R Spot : Type) [Mul R] [Add R] [One R] where
  defect : R → Twist Spot → ℝ
  nonneg : ∀ a D, 0 ≤ defect a D
  mul_le : ∀ a b D E, defect (a * b) (addTw D E) ≤ defect a D + defect b E
  add_le : ∀ a b D E, defect (a + b) (joinTw D E) ≤ defect a D + defect b E
  identity_local : ∀ D p, -D p ≤ defect 1 D

variable (C : Calculus R Spot)

/-- The two complementary rank-half terms incur at most two copies of the defect. -/
theorem half_extraction {a u v w wi s : R} {E H : Twist Spot}
    (hu : C.defect u H = 0)
    (hv : C.defect v zeroTw = 0)
    (hw : C.defect w zeroTw = 0)
    (hwi : C.defect wi zeroTw = 0)
    (heq : (u * a * v) + (w * (u * a * v) * wi) = s) :
    C.defect s (addTw H E) ≤ 2 * C.defect a E := by
  have h1 := C.mul_le u a H E
  rw [hu, zero_add] at h1
  have h2 := C.mul_le (u * a) v (addTw H E) zeroTw
  rw [add_zeroTw, hv, add_zero] at h2
  have h3 := C.mul_le w (u * a * v) zeroTw (addTw H E)
  rw [zeroTw_add, hw, zero_add] at h3
  have h4 := C.mul_le (w * (u * a * v)) wi (addTw H E) zeroTw
  rw [add_zeroTw, hwi, add_zero] at h4
  have h5 := C.add_le (u * a * v) (w * (u * a * v) * wi) (addTw H E) (addTw H E)
  rw [join_self, heq] at h5
  linarith

/-- A signed inverse forces a lower bound at the selected prime, irrespective
of any nonnegative charge on disjoint spots. -/
theorem scalar_lower {s t : R} {F T : Twist Spot} {p : Spot}
    (ht : C.defect t T = 0) (hinv : t * s = 1) :
    -(T p + F p) ≤ C.defect s F := by
  have h := C.mul_le t s T F
  rw [ht, zero_add, hinv] at h
  have h' := C.identity_local (addTw T F) p
  exact le_trans h' h

/-- Quantitative lower bound for the actual rank-half extraction pattern. -/
theorem half_height_lower {a u v w wi s t : R} {H T : Twist Spot} {p : Spot} {c : ℝ}
    (hu : C.defect u H = 0)
    (hv : C.defect v zeroTw = 0)
    (hw : C.defect w zeroTw = 0)
    (hwi : C.defect wi zeroTw = 0)
    (ht : C.defect t T = 0)
    (hextract : u * a * v + w * (u * a * v) * wi = s)
    (hinv : t * s = 1)
    (hHp : H p = 0) (hTp : T p = -c) :
    c / 2 ≤ C.defect a zeroTw := by
  have h1 := half_extraction C (E := zeroTw) hu hv hw hwi hextract
  rw [add_zeroTw] at h1
  have h2 := scalar_lower C (F := addTw H zeroTw) (p := p) ht hinv
  rw [add_zeroTw, hHp, hTp, add_zero, neg_neg] at h2
  linarith

/-- Lower bound on every coordinate of a zero-defect twist, using the
determinant identity as a separate obligation. The exact charged prime input
is P, which has zero coordinates off p. -/
theorem minimum_twist_lower {a u v w wi s t : R} {E H T P : Twist Spot}
    {p : Spot} {c : ℝ}
    (ha : C.defect a E = 0)
    (hu : C.defect u H = 0)
    (hv : C.defect v zeroTw = 0)
    (hw : C.defect w zeroTw = 0)
    (hwi : C.defect wi zeroTw = 0)
    (ht : C.defect t T = 0)
    (hextract : u * a * v + w * (u * a * v) * wi = s)
    (hinv : t * s = 1)
    (hHp : H p = 0) (hTp : T p = -c)
    (hPp : P p = c) (hPoff : ∀ q, q ≠ p → P q = 0)
    (hdet : C.defect 1 (fun q => 8 * E q) = 0) :
    ∀ q, P q ≤ E q := by
  intro q
  by_cases hq : q = p
  · subst q
    have h1 := half_extraction C (E := E) hu hv hw hwi hextract
    have h2 := scalar_lower C (F := addTw H E) (p := p) ht hinv
    rw [ha, mul_zero] at h1
    change -(T p + (H p + E p)) ≤ C.defect s (addTw H E) at h2
    rw [hHp, hTp, zero_add] at h2
    rw [hPp]
    linarith
  · have h := C.identity_local (fun q => 8 * E q) q
    rw [hdet] at h
    rw [hPoff q hq]
    linarith

#print axioms half_extraction
#print axioms half_height_lower
#print axioms minimum_twist_lower

end Arithmon.ChargedOctonions.DefectLogic
