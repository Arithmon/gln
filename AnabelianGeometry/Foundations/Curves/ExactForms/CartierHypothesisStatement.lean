import Mathlib
import AnabelianGeometry.Foundations.Curves.ExactForms.Statement

namespace PadicSections
namespace G

def CartierKernelExactFiniteDim : Prop :=
  ∀ (p : ℕ) (k F : Type) [Field k] [Field F] [Algebra k F], IsAlgClosed k → CharP k p → p.Prime →
    PadicSections.B.IsFunField k F → HasCartierKernelExact k F p

end G
end PadicSections
