import AbelianVarieties.PadicPeriodBound.SiegelFamilies.ThetaSeries.ClassicalProperties
import AbelianVarieties.PadicPeriodBound.HeightLimitLattices.Heights.AbelianHeightProperties
import AbelianVarieties.PadicPeriodBound.HeightLimitLattices.Heights.AbelianReduction

namespace MumfordTateTateForms.LG.LevelRing
theorem stk : Stk := ⟨AH.facts2, AH.projectiveImmersionSiegel_holds, fun g => ⟨_, AH.hasRed g⟩⟩
end MumfordTateTateForms.LG.LevelRing
