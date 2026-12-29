import Mathlib
import AnabelianGeometry.Foundations.OrdinaryCovers.CartierOperator.Hypotheses
import AnabelianGeometry.Foundations.Ordinarity.FunctionFields.UniformizerNotPower
import AnabelianGeometry.Foundations.Ordinarity.FunctionFields.FrobeniusIndependence
import AnabelianGeometry.Foundations.Ordinarity.FunctionFields.DiscreteOfBound
import AnabelianGeometry.Foundations.Ordinarity.FunctionFields.ValueGroupCosets
import AnabelianGeometry.Foundations.Ordinarity.FunctionFields.FiniteOverAdjoin

namespace PadicSections
namespace Y

theorem placesDiscrete_holds₂ (q : ℕ) : PadicSections.Z.PlacesDiscrete₂.{0} q :=
  PadicSections.Z.placesDiscreteImplication_holds.{0} q (PadicSections.Z.placeHasTranscendentalUnconditional_holds.{0} q) (PadicSections.Z.finiteOverTranscendentalUnconditional_holds.{0} q)
    (PadicSections.Z.valueCosetsBoundUnconditional_holds.{0} q) (PadicSections.Z.discreteOfCosetBoundUnconditional_holds.{0} q)

end Y
end PadicSections
