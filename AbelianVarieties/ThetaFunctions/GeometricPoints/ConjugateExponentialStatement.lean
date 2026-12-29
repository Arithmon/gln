import AbelianVarieties.ThetaFunctions.Assembly.Lemmas
import AbelianVarieties.ThetaFunctions.GeometricPoints.AlgebraicMapDefs
import AbelianVarieties.ThetaFunctions.Exponential.DifferentialsBaseChange
import AbelianVarieties.ThetaFunctions.FieldEmbeddings.CountableSubfield
import AbelianVarieties.ThetaFunctions.FieldEmbeddings.ComplexEmbedding
import AbelianVarieties.ThetaFunctions.GeometricPoints.ExponentialLatticeStatement
import AbelianVarieties.ThetaFunctions.GeometricPoints.ExponentialMap

namespace ThetaGeometricPoints

open CategoryTheory AlgebraicGeometry NumberField IsDedekindDomain Five
variable {K F : Fld}

def ExpConjugate : Prop :=
  ∀ (K : Fld) (X : AbVar K) (U : X.X.left.Opens) (t : Fin (dim X) → Γ(X.X.left, U))
    (σ τ : K →+* ℂ) (u : (Fin (dim X) → ℂ) →+ AdditiveValuedPoints X σ), IsExp t u →
    ∃ v : (Fin (dim X) → ℂ) →+ AdditiveValuedPoints X τ, IsExp t v

end ThetaGeometricPoints
