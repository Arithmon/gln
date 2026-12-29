import Mathlib
import AnabelianGeometry.Foundations.Algebra.WittLift.Main
import AnabelianGeometry.Foundations.Algebra.WittLift.Congruence
import AnabelianGeometry.Foundations.Algebra.WittLift.Monic
import AnabelianGeometry.Foundations.Algebra.WittLift.Reduction

noncomputable section

namespace PadicSections
namespace G
namespace FactsThree

open StableImageTrace WittFunctionFieldModel TeichmullerLiftProperties

theorem factsHold_of_three (hA : EtaleExtensionFrobeniusDecomposition) (h1 : WRes) (h5 : DerUnit) : FactsHold :=
  FactsGlue.factshold_of hA h1 FactsRed.redex_holds FactsSiCong.sicong_holds
    TeichmullerLiftMonic.teichmullerLift_monic h5

end FactsThree
end G
end PadicSections
