import Mathlib
import AnabelianGeometry.Foundations.RigidGeometry.AbelTheorem.EffectiveProductProof
import AnabelianGeometry.Foundations.Curves.ConstantFieldExtension.SpanOfFunctions
import AnabelianGeometry.Foundations.Curves.ConstantFieldExtension.SeparatingElement
import AnabelianGeometry.Foundations.Curves.ConstantFieldExtension.DualBasis
import AnabelianGeometry.Foundations.Curves.ConstantFieldExtension.IntegralPolynomials
noncomputable section
namespace PadicSections.G.LocalCurveModels

theorem finite_part_positive_divisor_of_model (hM2 : M2) (hM3 : M3) (hX1 : X1) (hSa : DiscSeriesAlgebra) : FinitePartPositiveDivisor :=
  finite_part_positive_divisor_of hM2 hM3 hX1 (poleCombinationSpan_of_hypotheses existsSeparatingTranscendental_holds integralMultiplierIntoSpan_holds poleClearingMultiplier_holds) hSa
end PadicSections.G.LocalCurveModels
