import Arithmon.ChargedOctonions.MatrixWitness

/-! The recurrence input is small enough to check by kernel reduction alone.
The imported wider finite certificates use native_decide, but these lemmas
do not invoke them; the axiom audit verifies this separation. -/
namespace Arithmon.ChargedOctonions.KernelRecurrence
open FiniteCertificate MatrixWitness
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def recurrenceOK (w : Witness) : Bool :=
  let z : Int := 2^w.d
  let u := w.qNum.getD 0 0
  sub (matmul w.X w.X) (scale u w.X) == scale (-(z^2)) eye

theorem allRecurrences : witnesses.all recurrenceOK = true := by decide


-- An explicit choice of four independent rows for each of the 23 witnesses.
def rowSelections : List (List Nat) := [[0, 4, 5, 6], [0, 3, 5, 6], [0, 3, 5, 6], [0, 2, 4, 6], [0, 1, 4, 5], [0, 4, 5, 6], [0, 4, 5, 6], [0, 1, 4, 5], [0, 2, 4, 6], [0, 4, 5, 6], [0, 1, 4, 5], [0, 1, 4, 5], [0, 4, 5, 6], [0, 4, 5, 6], [0, 1, 4, 5], [0, 1, 4, 5], [0, 4, 5, 6], [0, 2, 4, 6], [0, 1, 4, 5], [0, 4, 5, 6], [0, 4, 5, 6], [0, 1, 4, 5], [0, 2, 4, 6]]

def span4 (X : Mat8) (rows : List Nat) : List Nat :=
  (List.range 16).map fun mask =>
    (List.range 4).foldl (fun word i =>
      if (mask / 2^i) % 2 == 1 then
        Nat.xor word (codeOf (row X (rows.getD i 8)))
      else word) 0

def rankCertificate (w : Witness) (rows : List Nat) : Bool :=
  let S := span4 w.X rows
  (rows.length == 4) &&
  rows.all (fun i => i < 8) &&
  (S.eraseDups.length == 16) &&
  idx.all (fun i => S.contains (codeOf (row w.X i)))

theorem allRankCertificates :
    (witnesses.zip rowSelections).all (fun (w,rs) => rankCertificate w rs) = true := by decide

theorem rankCertificateCoverage : rowSelections.length = witnesses.length := by decide

#print axioms allRankCertificates


/-- All input identities needed for the rank/recurrence argument, except for
the determinant sign (its absolute value follows from the perfect Gram identity).
All arithmetic below is small and reduced by the kernel. -/
def seedInputOK (w : Witness) : Bool :=
  let c := cases.getD w.marking case0
  let B := trans c.basis
  let G2 := matmul c.basis B
  let raw := mulOct (mulOct (row c.basis w.i) (row c.basis w.j)) (conj (row c.basis w.k))
  let z : Int := 2^w.d
  let u := w.qNum.getD 0 0
  (w.marking < 30) && (0 < w.d) && (c.expected == w.d) &&
  (w.i < 8) && (w.j < 8) && (w.k < 8) &&
  (w.qNum.length == 8) && shape w.X &&
  (scaleVec 8 w.qNum == scaleVec (2*z) raw) &&
  (dot w.qNum w.qNum == (2*z)^2) &&
  (u % 2 == 1) &&
  (matmul (stdLeft w.qNum) B == scale 2 (matmul B w.X)) &&
  (matmul (matmul (trans w.X) G2) w.X == scale (z^2) G2)

theorem allSeedInputs : witnesses.all seedInputOK = true := by decide
theorem allPerfectGram : cases.all gramOK = true := by decide
#print axioms allSeedInputs
#print axioms allPerfectGram

#print axioms allRecurrences

end Arithmon.ChargedOctonions.KernelRecurrence
