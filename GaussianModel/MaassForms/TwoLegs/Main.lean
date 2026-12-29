import GaussianModel.MaassForms.TwoLegs.Theta.Main
import GaussianModel.MaassForms.TwoLegs.ExactSolutions.Main
import GaussianModel.MaassForms.TwoLegs.Boxes.Main
import GaussianModel.MaassForms.TwoLegs.Flow.Main
import GaussianModel.MaassForms.TwoLegs.Patterns.Existence
import GaussianModel.MaassForms.TwoLegs.Patterns.Main
import GaussianModel.MaassForms.TwoLegs.Square.Main
import GaussianModel.MaassForms.TwoLegs.FixedLeg.Main

namespace Maass.Legs

example : ExactLines ∧ Boxes ∧ HasFlows ∧ Unstable ∧ Squares ∧ Frozen ∧ ConstantOrbits := by and_intros <;> infer_instance

end Maass.Legs
