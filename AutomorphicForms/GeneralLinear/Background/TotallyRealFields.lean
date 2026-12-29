import AutomorphicForms.GeneralLinear.Background.ExactWeakTransfers
import AutomorphicForms.GeneralLinear.Background.BoundsEveryFinitePlace

open NumberField RamanujanSelberg

namespace GeneralLinearForms.SatakeSystemBackground

def LastEvT : Prop := LiftsAndProducts → ∀ (k : Type) [Field k] [NumberField k] [IsTotallyReal k], FinitePlaceBoundOfAlmostEverywhere k ∧ (HalfIntegralExponents → TemperedOfAlmostEverywhereTempered k ∧ TemperedOfOneFinitePlace₂ k ∧ Uns k ∧ (ExponentsAdd → SinglePlaceTemperednessFacts k))

end GeneralLinearForms.SatakeSystemBackground
