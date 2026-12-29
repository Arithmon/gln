import Functoriality.SmallRank.Assembly.CMFields.Main02
import Functoriality.SmallRank.PadicGroups.LocalLanglands.MainTheorems
import Functoriality.SmallRank.EllipticCurves.TateModule.CrystallineLefschetz
import Functoriality.SmallRank.EllipticCurves.TateModule.WeierstrassScheme
import Functoriality.SmallRank.PadicHodgeTheory.BreuilKisinModules.Filtrations
import Functoriality.SmallRank.PadicHodgeTheory.PotentialDiagonalisability.Main02

namespace DeRhamReciprocity.N.CrystallinePotDiagonalizableInputs
theorem vaMain : ModularityOverCMFields.Main := ModularityOverCMFields.Final.main
theorem hasCoh : UnitarySimilitudeShimura.HasCoh := LocalLanglandsCorrespondence.Top.coh
theorem goodReductionCrystalline_holds : EllipticTateModule.T.GoodReductionCrystalline := EllipticTateModule.crys hasCoh EllipticTateModule.L.cheb EllipticTateModule.weierstrassProjectiveModel_holds EllipticTateModule.L.pm EllipticTateModule.L.existenceProperty EllipticTateModule.L.goodReductionBasics₂ EllipticTateModule.L.tateModuleGoodReduction₂ EllipticTateModule.L.tateDeterminantCyclotomic_holds EllipticTateModule.L.n2
theorem localPotDiagonalizable_holds (p : ℕ) [Fact p.Prime] : PadicHodge.T.LocalPotDiagonalizable p := PadicHodge.localPotDiagonalizable_of_EG p (BreuilKisin.eg p)
end DeRhamReciprocity.N.CrystallinePotDiagonalizableInputs
