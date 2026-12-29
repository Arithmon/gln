import Mathlib
import AnabelianGeometry.Foundations.Statements.CurveModels.Part08
import AnabelianGeometry.Foundations.Statements.Models.OrdersOnModels
import AnabelianGeometry.Foundations.Statements.Models.BoundedDegreePoints
import AnabelianGeometry.Foundations.Curves.BoundedDegreePoints.Main
namespace PadicSections.G.LocalCurveModels
theorem LtJ_T_of
    (cyclotomicLemma_UL : PadicSections.G.LocalCurveModels.X.BoundedDegreePointsHaveLimits)
    (cyclotomicLemma_allLayersGenusZero : PadicSections.G.LocalCurveModels.X.LocalElementsAreFractions)
    (hSq : PadicSections.G.LocalCurveModels.GaussModelSubfieldStatementA)
    (cyclotomicLemma_OnB : PadicSections.G.LocalCurveModels.X.OnB) :
    PadicSections.G.LocalCurveModels.X.BoundedDegreeModelStatementB := by
  exact PadicSections.G.LocalCurveModels.X.To_of cyclotomicLemma_UL cyclotomicLemma_allLayersGenusZero hSq cyclotomicLemma_OnB
end PadicSections.G.LocalCurveModels
