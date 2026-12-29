import Mathlib
import AnabelianGeometry.Foundations.Assembly.FibreDifference.Main
import AnabelianGeometry.Foundations.Curves.MovingPoint.FromGenericStep
import AnabelianGeometry.Foundations.Curves.MovingPoint.GenericStep
import AnabelianGeometry.Foundations.Curves.ReducedDivisors.Main03

namespace PadicSections
namespace G

theorem saVBlockOut_holds : SaVBlockOut := sa_vBlock_of_gen sa_vSplGenT_holds

theorem saCore_holds : ∀ p l n : ℕ, ReducedPolesTransfer p l n :=
  fun p l n => sa_core_of_V p l n saVBlockOut_holds

end G
end PadicSections
