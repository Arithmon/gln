import Functoriality.SmallRank.EllipticCurves.LocalGlobalCompatibility.AuxiliaryField
import Functoriality.SmallRank.EllipticCurves.TateModule.Main
import Functoriality.SmallRank.Curves.DiagonalCurves.PlacesAndInertia
import Functoriality.SmallRank.EllipticCurves.GaloisImage.SplitPrimes
import Functoriality.SmallRank.EllipticCurves.TateModule.WeierstrassScheme
import Functoriality.SmallRank.EllipticCurves.GaloisImage.Defs
import Functoriality.SmallRank.ClassFieldTheory.AlgebraicCharacters.HodgeTateCharacters
import Functoriality.SmallRank.ClassFieldTheory.Reciprocity.Chebotarev
noncomputable section
namespace TotallyRealModularity
theorem locMOf : LocMOf := fun mf C S sm ru pu fa mz st bg od tx tg br =>
  FrobeniusRootsBaseChange.localFactorNonIntegralJ_of_inputs ⟨mf, C, S, sm, ru, pu, fa, mz, st, bg, od, tx, tg, br, WeilDeligneTheory.solvableExtPrescribedCompletions_of_cft_of_cheb ClassFieldsTheory.classFieldTheory_of_reciprocity ClassFieldsTheory.chebotarev_holds₂,
    EllipticTateModule.fullImagePersists_of tx EllipticTateModule.L.tateDeterminantCyclotomic_holds EllipticTateModule.ine EllipticTateModule.dck EllipticTateModule.adequate₂, EllipticTateModule.du', EllipticTateModule.L.goodReductionBasics₂, EllipticTateModule.sel EllipticTateModule.L.cheb, EllipticTateModule.ine, EllipticTateModule.L.cheb⟩ EllipticTateModule.L.pm
end TotallyRealModularity
