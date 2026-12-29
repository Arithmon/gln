import Mathlib
import AnabelianGeometry.Foundations.Curves.GoodReduction.EqualCharacteristic
import AnabelianGeometry.Foundations.Curves.KummerReduction.Main
import AnabelianGeometry.Foundations.Curves.KummerReduction.PlaceReduction
import AnabelianGeometry.Foundations.Curves.KummerPlaceSeparation.Main
import AnabelianGeometry.Foundations.Assembly.GoodReduction.TowerDownFromKummer

namespace PadicSections
namespace G

theorem kummerReductionStep_of_hurwitz (hT : KummerCoverHurwitzFormula) : KummerStepGoodReduction :=
  kummer_step_of_hurwitz_sep hT (kummer_reduction_separates_places_of_restricts F0_holds.2.1 (kummer_reduction_restricts_of_place_reduction F0_holds.1)) F0_holds.1
    F0_holds.2.1 F0_holds.2.2.1

theorem towerGoodReduction_of_kummerHurwitz (hT : KummerCoverHurwitzFormula) : UnramifiedLTowerHasGoodReduction := towerGoodReduction_of_kummerStep (kummerReductionStep_of_hurwitz hT)

end G
end PadicSections
