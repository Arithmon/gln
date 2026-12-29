import Reciprocity.LocalLanglands.Archimedean.GammaEpsilonQuotient
import Reciprocity.LocalLanglands.Induction.BrauerInduction
import Reciprocity.LocalLanglands.Characters.Main
import Reciprocity.LocalLanglands.FunctionalEquations.Comparison
import Reciprocity.LocalLanglands.Consequences.GlobalCorrespondence
import Reciprocity.LocalLanglands.WeilGroups.Comparison
import Reciprocity.LocalLanglands.WeilGroups.FrobeniusEigenvalues
import Reciprocity.LocalLanglands.FunctionalEquations.DeligneSerreDivisors
import Reciprocity.LocalLanglands.EulerFactors.Main
import Reciprocity.LocalLanglands.CharacterFamily.GaloisCharacters
import Reciprocity.LocalLanglands.Consequences.Functoriality
import Reciprocity.LocalLanglands.Archimedean.DiscreteSeriesReflection
import Reciprocity.LocalLanglands.Induction.MackeyFormula
import Reciprocity.LocalLanglands.Archimedean.RealPlaceSigns
import Reciprocity.LocalLanglands.CuspidalSupport.HenniartIsometry
import Reciprocity.LocalLanglands.EulerFactors.RankinSelbergFactors
import Reciprocity.LocalLanglands.Characters.RankOne
import Reciprocity.LocalLanglands.Consequences.RootNumber
import Reciprocity.LocalLanglands.CuspidalSupport.JacquetShalikaBound
import Reciprocity.LocalLanglands.CuspidalSupport.WeilCharacter
import Reciprocity.LocalLanglands.Consequences.StrongArtin
import Reciprocity.LocalLanglands.FunctionalEquations.DeligneSerre
import Reciprocity.LocalLanglands.Weights.Main

namespace LocalLanglandsTheory
theorem localGlobal_of' (K : CompatibilityPrerequisites) (weil : St_weil) (reps : St_reps) (circle : St_circle) (seg : St_seg) (sep : St_sep) : LocalGlobal :=
  glue K weil reps circle seg sep s_gamma s_two lawsTranslation_holds s_bridge s_chars s_wt s_seven s_factor s_fac s_ev s_inner s_indRep s_ind s_family s_arch s_local s_cmp s_div
    deligneSerreDivisorComparison_holds rankOneCompatibility_holds henniartIsometry_holds brauerInductionReduction_holds cuspidalSupportCharacter_holds s_small s_fin s_outer s_root correspondenceOfCompatibility_holds s_transfers s_functoriality
end LocalLanglandsTheory
