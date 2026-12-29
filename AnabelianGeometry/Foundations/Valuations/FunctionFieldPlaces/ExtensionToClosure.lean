import Mathlib
import AnabelianGeometry.Foundations.AutomorphicForms.WhittakerSums.Main
import AnabelianGeometry.Foundations.Valuations.KummerChebotarev.ValuationExtension

namespace PadicSections
namespace G
namespace FunctionFieldLFunctionRoots

theorem liftEx_holds : LiftEx := by
  intro K _ s
  obtain ⟨V, hV⟩ := valuation_ring_extends_algebraic K (HE.Cl K) inferInstance s
  exact ⟨V, hV⟩

end FunctionFieldLFunctionRoots
end G
end PadicSections
