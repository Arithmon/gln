import Mathlib
import AnabelianGeometry.Foundations.Families.ArtinSchreierCharTwo.GenericCurveStatement
import AnabelianGeometry.Foundations.GroupTheory.DivisibleTorsionGroups.Divisibility
import AnabelianGeometry.Foundations.Curves.ArtinSchreierFamily.OddCharacteristicOfParts

namespace PadicSections
namespace G

theorem hh2_of_open (hTF : FrobeniusTraceFormula.TraceFormulaModPrimePower) (hS : KloostermanSumValues) (hI : UnramifiedRepCharTwo) (hC : KloostermanCount)
    (hL : KloostermanRankTwo) (hLim : KloostermanTateLimit) (hGl : KloostermanJacobianTorsionOfParts) (hGen : KloostermanGenericCurveExists)
    (hRed : KloostermanGoodReduction) (hUnr : KloostermanInertiaFixesTrace) (hOp : KloostermanOpenStabilizer) (hFix : KloostermanFixedPlaces) : ArtinSchreierFamilyCharTwo :=
  hh2_of_leaves
    (artinSchreierIsotypicFamily_of_kloosterman (kloostermanTateModuleExists_of_jacobian (hGl hTF torsionDivisibleOfCard_holds hGen hRed hUnr hOp hFix) hLim) hC hL)
    hS hI

end G
end PadicSections
