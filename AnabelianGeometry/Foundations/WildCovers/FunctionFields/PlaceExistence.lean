import Mathlib
import AnabelianGeometry.Foundations.OrdinaryCovers.CartierOperator.Statements
import AnabelianGeometry.Foundations.OrdinaryCovers.CartierOperator.Hypotheses
import AnabelianGeometry.Foundations.Ordinarity.FunctionFields.UniformizerNotPower
import AnabelianGeometry.Foundations.Ordinarity.FunctionFields.FrobeniusIndependence
import AnabelianGeometry.Foundations.Ordinarity.FunctionFields.DiscreteOfBound
import AnabelianGeometry.Foundations.Ordinarity.FunctionFields.ValueGroupCosets
import AnabelianGeometry.Foundations.Ordinarity.FunctionFields.FiniteOverAdjoin

namespace PadicSections
namespace Y

theorem L0In_OCaInPlace (q : ℕ) : PadicSections.Z.OCaInPlace.{0} q :=
  PadicSections.Z.OCaInPlaceLOf_pf q (PadicSections.Z.placesDiscreteImplication_holds q (PadicSections.Z.placeHasTranscendentalUnconditional_holds q) (PadicSections.Z.finiteOverTranscendentalUnconditional_holds q)
    (PadicSections.Z.valueCosetsBoundUnconditional_holds q) (PadicSections.Z.discreteOfCosetBoundUnconditional_holds q))

end Y
end PadicSections
