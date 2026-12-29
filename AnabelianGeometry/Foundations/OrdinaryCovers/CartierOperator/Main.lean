import Mathlib
import AnabelianGeometry.Foundations.OrdinaryCovers.CartierOperator.ReductionToHypotheses
import AnabelianGeometry.Foundations.OrdinaryCovers.CartierOperator.Hypotheses
import AnabelianGeometry.Foundations.Ordinarity.FunctionFields.UniformizerNotPower
import AnabelianGeometry.Foundations.Ordinarity.FunctionFields.SeparablePullback
import AnabelianGeometry.Foundations.Ordinarity.FunctionFields.FrobeniusIndependence
import AnabelianGeometry.Foundations.Ordinarity.FunctionFields.FrobeniusBasis
import AnabelianGeometry.Foundations.Ordinarity.FunctionFields.DiscreteOfBound
import AnabelianGeometry.Foundations.Ordinarity.FunctionFields.ValueGroupCosets
import AnabelianGeometry.Foundations.Ordinarity.FunctionFields.FiniteOverAdjoin
import AnabelianGeometry.Foundations.Ordinarity.FunctionFields.FrobeniusRank
import AnabelianGeometry.Foundations.Ordinarity.FunctionFields.WeakApproximation
import AnabelianGeometry.Foundations.Ordinarity.FunctionFields.FinitelyManyZeros
import AnabelianGeometry.Foundations.Ordinarity.FunctionFields.DivisorExists

universe u

namespace PadicSections
namespace Z
open PadicSections.B PadicSections.O

theorem cartier_properties (q : ℕ) :
    CartierOperatorExists₂.{u} q ∧ CartierOnExpansions.{u} q ∧ CartierCoefficientsSpan.{u} q ∧ DlogHolomorphic.{u} q ∧
      DlogIndependent.{u} q ∧ CartierInjectiveOnNewForms.{u} q ∧ CartierMapsBoundedPoles.{u} q ∧ CartierKeepsNewFormPart.{u} q ∧ RegularDlogOfCartierFixed.{u} q := by
  have hS := formPullbackInjCoprimeDegImplication_holds.{u} q (separableOfCoprimeDegreeUnconditional_holds.{u} q) (formPullbackInjSeparableUnconditional_holds.{u} q)
  have hFA := finiteOverTranscendentalUnconditional_holds.{u} q
  have hF := frobeniusUniformizerPowersSpanImplication_holds.{u} q (frobeniusRankLeImplication_holds.{u} q hFA) (frobeniusNonPowerPowersIndepUnconditional_holds.{u} q)
    (uniformizerNotQthPowerUnconditional_holds.{u} q)
  have hDA := placesDiscreteImplication_holds.{u} q (placeHasTranscendentalUnconditional_holds.{u} q) hFA (valueCosetsBoundUnconditional_holds.{u} q)
    (discreteOfCosetBoundUnconditional_holds.{u} q)
  have hE := existsPrincipalDivisorImplication_holds.{u} q (zeroCountLeDegreeImplication_holds.{u} q (placesWeakApproximationImplication_holds.{u} q hDA)) hFA hDA
  exact cartier_properties_of_hypotheses q (OCaInPlaceLOf_pf.{u} q hDA) (valueZPowUniformizerImplication_holds.{u} q hDA) hF hS hE

end Z
end PadicSections
