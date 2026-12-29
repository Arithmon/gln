import AbelianVarieties.ThetaFunctions.Assembly.Lemmas
import AbelianVarieties.ThetaFunctions.GeometricPoints.AlgebraicMapDefs
import AbelianVarieties.ThetaFunctions.Exponential.DifferentialsBaseChange
import AbelianVarieties.ThetaFunctions.FieldEmbeddings.CountableSubfield
import AbelianVarieties.ThetaFunctions.FieldEmbeddings.ComplexEmbedding
import AbelianVarieties.ThetaFunctions.GeometricPoints.ConjugateExponentialStatement
import AbelianVarieties.ThetaFunctions.Exponential.Conjugate
import AbelianVarieties.ThetaFunctions.GeometricPoints.BaseChangeMorphism
import AbelianVarieties.ThetaFunctions.Computability.Primes
import AbelianVarieties.ThetaFunctions.GeometricPoints.Defs

namespace ThetaParts

open NumberField Five ThetaGeometricPoints Matrix Complex MvPolynomial

def Pro {ι : Type} (x y : ι → ℂ) : Prop := ∃ c : ℂ, c ≠ 0 ∧ x = c • y

end ThetaParts
