import Functoriality.SmallRank.EllipticCurves.TateModule.Main
import Functoriality.SmallRank.EllipticCurves.TateModule.TorsionFields
import Functoriality.SmallRank.EllipticCurves.TateModule.WeierstrassScheme
import Functoriality.SmallRank.EllipticCurves.TateModule.CrystallineLefschetz
import Functoriality.SmallRank.Curves.DiagonalCurves.PlacesAndInertia
import Functoriality.SmallRank.EllipticCurves.GaloisImage.SplitPrimes
import Functoriality.SmallRank.EllipticCurves.GaloisImage.BigImage
import Functoriality.SmallRank.EllipticCurves.GaloisImage.ImaginaryQuadraticHeckeCharacter
import Functoriality.SmallRank.EllipticCurves.GaloisImage.TeichmullerSection
import Functoriality.SmallRank.EllipticCurves.GaloisImage.DihedralCase
import Functoriality.SmallRank.EllipticCurves.GaloisImage.Defs
import Functoriality.SmallRank.EllipticCurves.GaloisImage.InertTraceZeroPlace
import Functoriality.SmallRank.EllipticCurves.GaloisImage.AuxiliaryPlaces
import Functoriality.SmallRank.EllipticCurves.TwistedModularCurve.Main02
import Functoriality.SmallRank.NumberFields.SUnits.Hermite
import Functoriality.SmallRank.ClassFieldTheory.AlgebraicCharacters.HodgeTateCharacters
namespace EllipticTateModule
theorem L.sel : T.SplitPrimesBoundedPPart := EllipticTateModule.sel L.cheb
theorem L.big : T.EllipticBigImage₃ := EllipticTateModule.big L.cheb WeilDeligneTheory.hermite L.existenceProperty L.goodReductionBasics₂ L.tateModuleGoodReduction₂ L.tateDeterminantCyclotomic_holds L.ordinaryUnramifiedQuotient_holds L.fiveTorsionSplitOrdinary_holds rec ine L.sel dck
theorem setup_coh (hc : UnitarySimilitudeShimura.HasCoh) : TotallyRealModularity.Setup :=
  have hR := frobeniusSqrtAndRootsOfUnity_of_inertia ine
  setup_of
    (auxiliaryChoices_nondihedral MoretBaillyTheory.twistedModularCurvePoint_holds L.existenceProperty L.goodReductionBasics₂ L.tateModuleGoodReduction₂ L.tateDeterminantCyclotomic_holds L.big (fullImagePersists_of L.existenceProperty L.tateDeterminantCyclotomic_holds ine dck adequate₂) L.sel ine psi (theta (gw L.cheb) ine)
      (e1s L.pm L.n3 ta L.existenceProperty L.goodReductionBasics₂ L.tateDeterminantCyclotomic_holds L.ordinaryUnramifiedQuotient_holds L.fiveTorsionSplitOrdinary_holds ine) (li1 ine) (li2 ine) hR (v2 L.cheb L.existenceProperty L.tateDeterminantCyclotomic_holds))
    (auxiliaryChoices_dihedral L.cheb L.existenceProperty L.goodReductionBasics₂ L.tateDeterminantCyclotomic_holds (dihedralTateInducedCM_of_ordinary_of_splitPrimes L.cheb L.existenceProperty L.goodReductionBasics₂ L.tateModuleGoodReduction₂ L.tateDeterminantCyclotomic_holds L.ordinaryUnramifiedQuotient_holds L.fiveTorsionSplitOrdinary_holds rec ine L.sel) (monomialImageBigPersists_of ine) L.sel ine hR)
    (fin (WeilDeligneTheory.solvableExtPrescribedCompletions_of_cft_of_cheb ClassFieldsTheory.classFieldTheory_of_reciprocity ClassFieldsTheory.chebotarev_holds₂) L.existenceProperty L.goodReductionBasics₂ L.tateModuleGoodReduction₂ L.tateDeterminantCyclotomic_holds uni' (crys hc L.cheb weierstrassProjectiveModel_holds L.pm L.existenceProperty L.goodReductionBasics₂ L.tateModuleGoodReduction₂ L.tateDeterminantCyclotomic_holds L.n2) du'
      (monomialImageBigPersists_of ine) (seed ine) ine)
    br L.sel hR L.existenceProperty L.goodReductionBasics₂ L.tateModuleGoodReduction₂ du'
end EllipticTateModule
