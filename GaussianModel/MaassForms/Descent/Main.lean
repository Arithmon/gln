import GaussianModel.MaassForms.Descent.SystemsAndFrames.Main
import GaussianModel.MaassForms.Descent.Counting.Main
import GaussianModel.MaassForms.Descent.Ideals.Main
import GaussianModel.MaassForms.Descent.Conclusion.Families
import GaussianModel.MaassForms.Descent.Conclusion.Theorem
import GaussianModel.MaassForms.Descent.Limit.Main
import GaussianModel.MaassForms.Descent.CompleteSystems.Main
import GaussianModel.MaassForms.Descent.TameElements.Main

namespace Maass.Descent

instance : TameElements := ⟨exists_tame⟩

instance : Theorem := theorem_of_pieces

instance : ForFamilies := forFamilies_of_theorem

end Maass.Descent
