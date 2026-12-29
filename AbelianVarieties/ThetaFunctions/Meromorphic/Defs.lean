import AbelianVarieties.ThetaFunctions.Assembly.Lemmas
import AbelianVarieties.ThetaFunctions.GeometricPoints.AlgebraicMapDefs
import AbelianVarieties.ThetaFunctions.Exponential.DifferentialsBaseChange
import AbelianVarieties.ThetaFunctions.FieldEmbeddings.CountableSubfield
import AbelianVarieties.ThetaFunctions.FieldEmbeddings.ComplexEmbedding
import AbelianVarieties.ThetaFunctions.GeometricPoints.ConjugateExponentialStatement
import AbelianVarieties.ThetaFunctions.Exponential.Conjugate
import AbelianVarieties.ThetaFunctions.GeometricPoints.BaseChangeMorphism
import AbelianVarieties.ThetaFunctions.Uniformization.OpenStabilizerHom
import Mathlib

namespace TorusMeromorphicFunctions.B.G

open Filter Topology Metric MvPolynomial
variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℂ E]

def IsLocallyAnalyticQuotient (F : E → ℂ) : Prop := ∀ a, ∃ p q : E → ℂ, AnalyticAt ℂ p a ∧ AnalyticAt ℂ q a ∧
  (∃ᶠ z in 𝓝 a, q z ≠ 0) ∧ ∀ᶠ z in 𝓝 a, q z ≠ 0 → p z = q z * F z

end TorusMeromorphicFunctions.B.G
