import AbelianVarieties.ThetaFunctions.Computability.Primes
import AbelianVarieties.ThetaFunctions.Exponential.Lattice
import AbelianVarieties.ThetaFunctions.GeometricPoints.TorsionCount

namespace ThetaAlgebraization

open NumberField Five ThetaGeometricPoints
variable {K : Fld} [NumberField K]

theorem mult : Multiplication := by
  exact multiplication_of expExists expLattice

end ThetaAlgebraization
