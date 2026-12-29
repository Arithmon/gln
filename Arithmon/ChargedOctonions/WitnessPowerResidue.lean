import Arithmon.ChargedOctonions.MatrixWitness
import Arithmon.ChargedOctonions.PowerResidue

/-! Connect the explicit 23 stored integer matrices to the universal mod-two
stabilisation theorem. The concrete hypotheses here are checked by ordinary
kernel reduction, not by the native-decision certificate imported elsewhere. -/
namespace Arithmon.ChargedOctonions.WitnessPowerResidue
open FiniteCertificate MatrixWitness PowerResidue
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def matrix (w : Witness) : Matrix (Fin 8) (Fin 8) ℤ :=
  fun i j => ent w.X i.val j.val
def traceNumer (w : Witness) : ℤ := w.qNum.getD 0 0
def denom (w : Witness) : ℤ := 2^w.d

def concreteOK (w : Witness) : Bool :=
  decide (matrix w * matrix w =
    traceNumer w • matrix w - (denom w * denom w) • (1 : Matrix (Fin 8) (Fin 8) ℤ)) &&
  decide ((traceNumer w : ZMod 2) = 1) &&
  decide ((denom w : ZMod 2) = 0)

theorem allConcrete : witnesses.all concreteOK = true := by decide

theorem concrete_of_mem {w : Witness} (hw : w ∈ witnesses) :
    (matrix w * matrix w =
      traceNumer w • matrix w - (denom w * denom w) • (1 : Matrix (Fin 8) (Fin 8) ℤ)) ∧
    (traceNumer w : ZMod 2) = 1 ∧ (denom w : ZMod 2) = 0 := by
  have h := List.all_eq_true.mp allConcrete w hw
  simpa [concreteOK, Bool.and_eq_true, decide_eq_true_eq, and_assoc] using h

/-- All 23 chosen matrices, every positive power, not only powers 1..5040. -/
theorem actual_witness_all_powers {w : Witness} (hw : w ∈ witnesses) (m : ℕ) :
    red (matrix w ^ (m+1)) = red (matrix w) := by
  obtain ⟨h, hu, hz⟩ := concrete_of_mem hw
  exact residue_all_powers (matrix w) (traceNumer w) (denom w) hu hz h m

#print axioms allConcrete
#print axioms actual_witness_all_powers
end Arithmon.ChargedOctonions.WitnessPowerResidue
