import Functoriality.SmallRank.EllipticCurves.TotallyRealModularity.AllTheorems
import Functoriality.SmallRank.EllipticCurves.HasseWeil.Main
import Functoriality.SmallRank.GaloisRepresentations.SerreNebentypus.Main
import Functoriality.SmallRank.GaloisRepresentations.FontaineMazurGL2.Main
import Functoriality.SmallRank.GaloisRepresentations.SerreConjecture.Finiteness
import Functoriality.SmallRank.GaloisRepresentations.PotentialAutomorphy.Main
namespace TotallyRealModularity
theorem modularity_main_theorems : (Main ∧ HasseWeilTotallyReal ∧ SatoTateNonCMTotallyReal ∧ SerreCMCriterion ∧ RealJModularityCMField ∧ ReciprocalGenusTwoModularity) ∧
    (SerreAny ∧ SerreAll ∧ SerreFiniteFlatAnyCharacter ∧ SerreFlat) ∧
    (G.FontaineMazurStatements.FontaineMazurParallelWeight ∧ G.FontaineMazurStatements.FontaineMazurAnyResidueField ∧ FontaineMazurOrdinaryAnyCharacter ∧ FontaineMazurOrdinaryLevelPrimeToP) ∧ (G.FontaineMazurStatements.CompatibleSystemModularityParallel ∧ OrdinaryCompatibleSystemModular) :=
  ⟨⟨main, mainZ, satoTateCM, cmCrit, realJAll, genus2⟩, ⟨serreAny, serreAll, serreFlatN, serreFlat⟩,
    ⟨G.fm, D.fontaine_mazur_any_residue_field, fontaineMazurOrdN, fontaineMazurOrdL⟩, G.sys, ordinaryCompatibleSystemModular_holds⟩
end TotallyRealModularity
