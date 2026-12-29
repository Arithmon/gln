import Mathlib
import AnabelianGeometry.Foundations.LFunctions.LefschetzRationality.FromThreeSteps
import AnabelianGeometry.Foundations.GaloisCohomology.CrossedHomomorphismTrace.Main

noncomputable section

namespace PadicSections
namespace G
namespace FunctionFieldLFunctionRoots

theorem twistedLRational_of_setup_count (hb : ExistsTowerSetup) (hc : FixedPlaceTraceCount) : LratX :=
  twistedLRational_of_equivariant_setup_count equivariantTraceFormula_holds hb hc

end FunctionFieldLFunctionRoots
end G
end PadicSections
