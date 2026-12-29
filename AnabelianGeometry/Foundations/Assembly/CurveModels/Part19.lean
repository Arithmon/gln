import Mathlib
import AnabelianGeometry.Foundations.Statements.CurveModels.Part08
import AnabelianGeometry.Foundations.Statements.Models.BoundedDegreePoints
import AnabelianGeometry.Foundations.Combinatorics.BipartiteGraphFlows.Main
import AnabelianGeometry.Foundations.Curves.GenusOfReduction.Main
namespace PadicSections.G.LocalCurveModels
theorem LtJ_S2_of
    (hND : PadicSections.G.LocalCurveModels.NoDefect₂)
    (hM2 : PadicSections.G.LocalCurveModels.M2)
    (hM3 : PadicSections.G.LocalCurveModels.M3)
    (hM4 : PadicSections.G.LocalCurveModels.M4)
    (hCn : PadicSections.G.LocalCurveModels.ModelConstantsStatement) :
    PadicSections.G.LocalCurveModels.X.BoundedDegreeModelStatementA := by
  have hFL : PadicSections.G.LocalCurveModels.GraphFlowStatement := PadicSections.G.LocalCurveModels.bipartiteGraphFlows_holds
  exact PadicSections.G.LocalCurveModels.X.Ge_of hND hM2 hM3 hM4 hCn hFL
end PadicSections.G.LocalCurveModels
