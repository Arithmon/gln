import Mathlib
import AnabelianGeometry.Foundations.Curves.ResidueDiscCount.FromSeparatingChart
import AnabelianGeometry.Foundations.Curves.ResidueDiscCount.NormOneFunctions
import AnabelianGeometry.Foundations.Curves.ResidueDiscCount.WholeDisc
import AnabelianGeometry.Foundations.Curves.SeparatingChart.Main
import AnabelianGeometry.Foundations.Curves.ApproximationNorm.Main
noncomputable section
namespace PadicSections.G.LocalCurveModels

theorem residueDiscCount_of_parts (h0 : M0) (h1 : M1) (h2 : M2) (h3 : M3) (hND : NoDefect₂) : ModelConstantsStatement :=
  modelConstants_of_separatingChart_of_wholeDisc h2 (existsSeparatingChart_holds h0 h1 h3) (wholeDiscIdentity_of_normOne (wholeDiscIdentityNormOne_of_noDefect hND h1) (existsApproximateInverseConstants_holds h0))

end PadicSections.G.LocalCurveModels
