import Mathlib
import AnabelianGeometry.Foundations.Statements.CurveModels.Part08
import AnabelianGeometry.Foundations.PadicHodgeTheory.FrobeniusFixedField.Main
import AnabelianGeometry.Foundations.Valuations.GaussPointsOfDiscs.GaussCoordinate
namespace PadicSections.G.LocalCurveModels
theorem LtJ_G_of
    (hM0 : PadicSections.G.LocalCurveModels.M0) :
    PadicSections.G.LocalCurveModels.P4 ∧
    PadicSections.G.LocalCurveModels.ExistsGaussCoordinateScaledDiscs := by
  exact ⟨PadicSections.G.LocalCurveModels.P4_holds, PadicSections.G.LocalCurveModels.existsGaussCoordinateScaledDiscs_holds hM0⟩
end PadicSections.G.LocalCurveModels
