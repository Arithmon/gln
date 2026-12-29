import AnabelianGeometry.Foundations.Assembly.UnramifiedCorrespondence.HigherDimensionalDefs
import AnabelianGeometry.Foundations.EtaleCohomology.LocalSystems.Reduction
import AnabelianGeometry.Foundations.EtaleCohomology.LocalSystems.Minimal
import AnabelianGeometry.Foundations.GaloisRepresentations.TwistClasses.Orthogonality
import AnabelianGeometry.Foundations.GaloisRepresentations.Weights.TraceLinearity
import AnabelianGeometry.Foundations.RepresentationTheory.CliffordTheory.Main
import AnabelianGeometry.Foundations.FundamentalGroups.CurvesAndFunctionFields.Main
namespace PadicSections.G.FunctionFieldLanglands
open LocalSystemEquidistribution in
theorem ks_of_asmH (h : HigherDimensionalFacts) (b : HCh ∧ HAv ∧ MergeForAll ∧ ConjugateInductionRestriction ∧ WeakChebotarevFunctionField) : CurveSystemFacts := by
  obtain ⟨p, -, -, -, k, -, m, c2, -⟩ := h
  obtain ⟨a, v, r, i, w⟩ := b
  exact ⟨a, v, r, i, xRed_of p curveAsChartDictionary_holds k clifford_holds, xMin_of p curveAsChartDictionary_holds c2 v,
    hOrth_of p curveAsChartDictionary_holds m v, w, lin_holds, curveAsChartDictionary_holds⟩
end PadicSections.G.FunctionFieldLanglands
