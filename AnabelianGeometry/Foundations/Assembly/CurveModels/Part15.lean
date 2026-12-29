import Mathlib
import AnabelianGeometry.Foundations.Statements.CurveModels.Part08
import AnabelianGeometry.Foundations.Statements.Models.BoundedDegreePoints
import AnabelianGeometry.Foundations.Curves.PicardReduction.Main
namespace PadicSections.G.LocalCurveModels
theorem curveModels_onB_of_statements
    (hND : PadicSections.G.LocalCurveModels.NoDefect₂)
    (hM2 : PadicSections.G.LocalCurveModels.M2)
    (hCn : PadicSections.G.LocalCurveModels.ModelConstantsStatement)
    (hM3 : PadicSections.G.LocalCurveModels.M3)
    (hM4 : PadicSections.G.LocalCurveModels.M4)
    (hM7 : PadicSections.G.LocalCurveModels.M7) :
    PadicSections.G.LocalCurveModels.X.OnB := by
  exact PadicSections.G.LocalCurveModels.X.OnB_of hND hM2 hCn hM3 hM4 hM7
end PadicSections.G.LocalCurveModels
