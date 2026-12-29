import Mathlib
import AnabelianGeometry.Foundations.Valuations.AttainedBound.Reduction
import AnabelianGeometry.Foundations.Valuations.AttainedBound.FormsExistence
import AnabelianGeometry.Foundations.Valuations.AttainedBound.CharpolyCriterion
import AnabelianGeometry.Foundations.Valuations.AttainedBound.CharpolyPolynomial
import AnabelianGeometry.Foundations.Valuations.AttainedBound.FiniteOverForms
import AnabelianGeometry.Foundations.Valuations.GaussValuation.ExtensionExists

noncomputable section

namespace PadicSections
namespace G

theorem GrdNineA_holds : IntegralLatticeFree :=
  GrdNineAChain_of (GrdNineAForms_of GrdGaussEx_holds GrdNineAFormsChar_holds GrdNineAPol_coord)
    GrdNineAInt_lift

end G
end PadicSections
