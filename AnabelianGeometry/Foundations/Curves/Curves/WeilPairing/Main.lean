import Mathlib
import AnabelianGeometry.Foundations.Curves.Curves.WeilPairing.Basic
import AnabelianGeometry.Foundations.Curves.Curves.WeilReciprocity.Main
import AnabelianGeometry.Foundations.Curves.Curves.RiemannRoch.AlgebraicallyClosed
import AnabelianGeometry.Foundations.CurvesGoodReduction.Curves.BasicProperties
import AnabelianGeometry.Foundations.CurvesGoodReduction.Curves.MovingLemma
import AnabelianGeometry.Foundations.CurvesGoodReduction.Curves.PrincipalDegreeZero
import AnabelianGeometry.Foundations.CurvesGoodReduction.WeilPairing.LevelCompatibility

namespace PadicSections
namespace K

open B V

theorem ClPair_main : WeilPairingExists₂.{0} :=
  ClPair_gen CBaseT_base weil_reciprocity_algClosed (CPMove_gen CBaseT_base riemannRoch_algClosed)
    (principalDegreeZeroOfBaseFacts_holds CBaseT_base riemannRoch_algClosed)

theorem ClLev_main : WeilPairingLevelCompat.{0} :=
  weilPairing_level_compatibility_universe_zero CBaseT_base weil_reciprocity_algClosed (CPMove_gen CBaseT_base riemannRoch_algClosed)

end K
end PadicSections
