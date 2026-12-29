import AbelianVarieties.ThetaFunctions.AlgebraicTheta.Defs
import AbelianVarieties.ThetaFunctions.Computability.Primes
import AbelianVarieties.ThetaFunctions.GeometricPoints.Defs

namespace ConjugateThetaModels

open Five ThetaAlgebraization AnalyticThetaSeries.K Matrix
open ThetaGeometricPoints NumberField
section
variable {n n' : Type} [Fintype n] [DecidableEq n] [Fintype n'] [DecidableEq n']

def Lin₂ (Ω : Matrix n n ℂ) (Ω' : Matrix n' n' ℂ) (φ : RationalVectorPair n → RationalVectorPair n') : Prop :=
  ∃ N : Matrix n' n ℂ, ∀ a, per Ω' (re (φ a)) = N *ᵥ per Ω (re a)

end

end ConjugateThetaModels
