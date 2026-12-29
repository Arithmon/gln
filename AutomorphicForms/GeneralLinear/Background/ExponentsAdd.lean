import AutomorphicForms.GeneralLinear.Background.SatakeExponents
import AutomorphicForms.GeneralLinear.Background.HalfIntegralExponents
import AutomorphicForms.GeneralLinear.Background.AdditiveArchimedeanExponents

open NumberField RamanujanSelberg

namespace GeneralLinearForms.SatakeSystemBackground

def ExponentsAdd : Prop := ∀ (F : Type) [Field F] [NumberField F] [IsTotallyReal F], AdditiveExponentsAtInfinity F

end GeneralLinearForms.SatakeSystemBackground
