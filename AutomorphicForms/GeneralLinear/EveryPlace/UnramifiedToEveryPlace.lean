import GaussianModel.Ramanujan.Statement
import AutomorphicForms.GeneralLinear.Background.TemperednessCorollaries
import AutomorphicForms.GeneralLinear.Background.MaassFormsEveryRank
import AutomorphicForms.GeneralLinear.Background.TracePolynomialDensity
import AutomorphicForms.GeneralLinear.Background.SphericalTemperedParameters
import AutomorphicForms.GeneralLinear.Background.ExponentsFromTransfers

namespace GeneralLinearForms.Main

def Bridge : Prop := (∀ n, RamanujanBound.Statement.Ramanujan n) → All

end GeneralLinearForms.Main
