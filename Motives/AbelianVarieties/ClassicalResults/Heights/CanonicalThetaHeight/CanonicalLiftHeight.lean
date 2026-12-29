import Motives.AbelianVarieties.ClassicalResults.ModuliSpaces.SiegelFamily.SmoothIrreducible
import Motives.AbelianVarieties.ClassicalResults.Families.Properties.Rigidity
import Motives.AbelianVarieties.ClassicalResults.Heights.CanonicalThetaHeight.WeilHeights
import Motives.AbelianVarieties.ClassicalResults.Heights.CanonicalThetaHeight.TateTelescoping
import Motives.AbelianVarieties.ClassicalResults.Heights.CanonicalThetaHeight.HeightMachine
import Motives.AbelianVarieties.ClassicalResults.Heights.CanonicalThetaHeight.ComplexAutomorphisms
import Motives.AbelianVarieties.ClassicalResults.Heights.CanonicalThetaHeight.HeisenbergStoneVonNeumann
import Motives.AbelianVarieties.ClassicalResults.Heights.CanonicalThetaHeight.LatticeAveraging
import Motives.AbelianVarieties.ClassicalResults.Heights.CanonicalThetaHeight.Independence
import Motives.AbelianVarieties.ClassicalResults.Heights.CanonicalThetaHeight.ThetaNullValues
import Motives.AbelianVarieties.ClassicalResults.Heights.CanonicalThetaHeight.ThetaConstants
import Motives.AbelianVarieties.ClassicalResults.Heights.CanonicalThetaHeight.SymmetricTranslates
import Motives.AbelianVarieties.ClassicalResults.Heights.CanonicalThetaHeight.PolarisedIsometry
import Motives.AbelianVarieties.ClassicalResults.Heights.CanonicalThetaHeight.OrthogonalityRelations
import Motives.AbelianVarieties.ClassicalResults.Heights.CanonicalThetaHeight.TorsionHeights
import Motives.AbelianVarieties.ClassicalResults.Heights.CanonicalThetaHeight.FrobeniusFixedBasis
import Motives.AbelianVarieties.ClassicalResults.Heights.CanonicalThetaHeight.AutomorphismAction
import Motives.AbelianVarieties.ClassicalResults.Heights.CanonicalThetaHeight.FrobeniusFixedPoint
import Motives.AbelianVarieties.ClassicalResults.Heights.CanonicalThetaHeight.FrobeniusFixedFrame
import Motives.AbelianVarieties.ClassicalResults.Heights.CanonicalThetaHeight.BasePointHeight
import Motives.AbelianVarieties.ClassicalResults.Heights.CanonicalThetaHeight.TateModuleEquivariance
import Motives.AbelianVarieties.ClassicalResults.Heights.CanonicalThetaHeight.SmallCanonicalLiftMember
import Motives.AbelianVarieties.ClassicalResults.Heights.CanonicalThetaHeight.CanonicalLiftTransport
import Motives.AbelianVarieties.ClassicalResults.Heights.CanonicalThetaHeight.AdditionConjugation
import Motives.AbelianVarieties.ClassicalResults.Heights.CanonicalThetaHeight.ReductionInjective
import Motives.AbelianVarieties.ClassicalResults.Heights.CanonicalThetaHeight.IntegralTranslations
import Motives.AbelianVarieties.ClassicalResults.Heights.CanonicalThetaHeight.Slices

namespace AbelianMotives.ClassicalResults₂.CanonicalThetaHeight
open ShtukaTheory.Abelian

theorem series_holds : LSeries := lSeries lHt (hNull lHt lTele lHeis lAvg)

theorem improve_holds : HImprove := improve_of SiegelFamily.frames_holds
  (SiegelFamily.sEquations SiegelFamily.complexMultiplicationInputs_holds₂ SiegelFamily.sHilb SiegelFamily.points_holds (SiegelFamily.sOpen SiegelFamily.complexMultiplicationInputs_holds₂) (SiegelFamily.sLocal SiegelFamily.complexMultiplicationInputs_holds₂)) sConj sSep sLin sSlices
  (lAct lSym) (lFix lSym complexAutomorphismExtension_holds) (lRigid lTrace complexAutomorphismExtension_holds) (lBase lHt lMachine complexAutomorphismExtension_holds) (lEqui lMoved) (lImprove (lSmall lHt lHeis) lMoved)

theorem lift_holds : SmallHeightCanonicalLiftOfTheta := lift_of improve_holds series_holds lLiftMove

theorem witness_lift (W : VersalFamily.Witness 2 3) {g : ℕ} (hg : 0 < g) :
    ∃ C : ℝ, ∀ (p : ℕ) (P : Polynomial ℤ) (j : Polynomial ℝ) (D : DeligneModule g p P j) v e x f T τ (b : ℝ), IsPrimeOver p v →
      (W.family g).p₀ ≤ p → (W.family g).IsLift D v e x f → IsUnit T → SiegelFamily.HasPeriod (SiegelFamily.chg ((W.family g).period (e ∘ x)) T) τ →
      HasProjectiveHeightLe (fun a : HomologyBasisIndex g → Fin 4 => cst τ fun i => (a i : ℕ) / 4) b →
      ∃ x' f', (W.family g).IsLift D v e x' f' ∧ height x' ≤ C * (2 * b + 2 * g + 1) := by
  have B (g) : Basic' (W.family g) := VersalFamily.basic_holds 2 3 W g (by norm_num) (SiegelFamily.witness_smooth W (by norm_num) g)
  have R : AbelianMotives.ClassicalResults₂.Rigid W.family := AbelianMotives.ClassicalResults₂.lRigid 2 W.family (fun g _ => B g) (VersalFamily.pairing_holds 2 3 W) (VersalFamily.rigid_holds 2 3 W)
  exact lift_holds W g (B g) fun y y' c w e e' h h' => R e e' hg hg h h'

end AbelianMotives.ClassicalResults₂.CanonicalThetaHeight
