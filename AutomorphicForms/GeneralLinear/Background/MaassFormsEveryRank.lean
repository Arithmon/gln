import AutomorphicForms.GeneralLinear.Background.BoundsEveryFinitePlace
import AutomorphicForms.GeneralLinear.Background.ClassicalHeckeOperators
import AutomorphicForms.GeneralLinear.Background.ClassicalLaplacian
import AutomorphicForms.GeneralLinear.Background.Defs
import AutomorphicForms.GeneralLinear.Background.SolubleTowerFamilies
import AutomorphicForms.GeneralLinear.Background.QuadraticSymbol
import AutomorphicForms.GeneralLinear.Background.NonEigenformCuspForms

open NumberField IsDedekindDomain Filter RamanujanSelberg

noncomputable section
namespace GeneralLinearForms.SatakeSystemBackground

def ClU : Prop := ClassicalForms.ClOf HalfIntegralExponents (ClassicalForms.ImpliesPurelyImaginary fun n _ => TemperedAlmostEverywhereInRank ℚ n) ∧ ClassicalForms.LapGe HalfIntegralExponents (TemperedAlmostEverywhereInRank ℚ) ∧ ClassicalForms.ClRamOf LiftsAndProducts fun n _ => TemperedAlmostEverywhereInRank ℚ n

end GeneralLinearForms.SatakeSystemBackground
