import Mathlib
import AnabelianGeometry.Foundations.Curves.PRank.FromFourSteps
import AnabelianGeometry.Foundations.Curves.PRank.FromTower
import AnabelianGeometry.Foundations.Curves.CartierInjectivity.FromSteps
import AnabelianGeometry.Foundations.Curves.CartierInjectivity.FormNonzero
import AnabelianGeometry.Foundations.Curves.CartierInjectivity.OrderConditionShift
import AnabelianGeometry.Foundations.Curves.CartierInjectivity.KernelCharTwo
import AnabelianGeometry.Foundations.Curves.CartierInjectivity.NewRegularForms
import AnabelianGeometry.Foundations.Curves.CartierInjectivity.Decomposition
import AnabelianGeometry.Foundations.Curves.CartierInjectivity.RegularOfOrderBound
import AnabelianGeometry.Foundations.Curves.PRank.CartierFixedCount
import AnabelianGeometry.Foundations.Curves.PRank.CartierFixedFormCount
import AnabelianGeometry.Foundations.Curves.CyclicCover.SplittingReduction
import AnabelianGeometry.Foundations.Curves.CyclicCover.Splitting
import AnabelianGeometry.Foundations.Curves.CyclicCover.Independence
import AnabelianGeometry.Foundations.Curves.PRank.ClassNumber
import AnabelianGeometry.Foundations.Curves.PRank.KernelMultiplicativity
import AnabelianGeometry.Foundations.Curves.PRank.TorsionPowers

namespace PadicSections
namespace G

theorem bOut_left (hPH : BSplitA_PullHolo) (hA : RegularFormComponents) (hRo : OrderOfRegularComponent) :
    PartnerCoversCharTwo :=
  bOut_of bPicFix bFixDim (BSplitG_main hPH BSplitE5_main BSplitI_main)
    (bOrd_of bOrdKer_main bOrdNz_main form_ne_zero_of_divisor BOrdDecP_main BOrdNewP_main hA bOrdRegIn_main
      hRo bOrdShift_main)

theorem bBlock_left (hT : OpenLevelAbstractSetting) (hR : ExistsLthRootInTower) (hS : StabilizerOpen) (hB : PicTorsionTransferRootsOfUnity) :
    VariantCharTwoThirdStep :=
  bBlock7_of hT hR hS hB classNumbersEqOfBijection_holds classNumberNormPowMultiple_holds pTorsionCardPrimePow_holds

end G
end PadicSections
