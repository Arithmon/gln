import AbelianVarieties.PadicPeriodBound.HeightLimitLattices.Heights.RationalMatrixIndex
import AbelianVarieties.PadicPeriodBound.HeightLimitLattices.ValuedLattices.FiniteFamilies
import AbelianVarieties.PadicPeriodBound.HeightLimitLattices.ValuedLattices.MeetPreservingMaps
import AbelianVarieties.PadicPeriodBound.HeightLimitLattices.ComplexReduction.PositiveForms
import AbelianVarieties.PadicPeriodBound.HeightLimitLattices.NumberFieldCharts.Charts
import AbelianVarieties.PadicPeriodBound.HeightLimitLattices.Heights.Basic
import AbelianVarieties.PadicPeriodBound.HeightLimitLattices.NumberFieldCharts.Laws
import AbelianVarieties.PadicPeriodBound.HeightLimitLattices.Lengths.ImagesPreimages
import AbelianVarieties.PadicPeriodBound.HeightLimitLattices.Lengths.Laws
import AbelianVarieties.PadicPeriodBound.HeightLimitLattices.LimitLattices.Existence
import AbelianVarieties.PadicPeriodBound.HeightLimitLattices.LimitLattices.Laws

namespace HeightLimitLattices
open AbcFoundations

theorem head : Head := by
  refine ⟨famLat, mapBox, fun L _ _ => chartLaws L, fun A dg => ?_⟩
  have T := tauLaws dg
  obtain ⟨_, H₀⟩ := htLaws₀ dg formLaws T
  obtain ⟨_, H⟩ := htLaws formLaws T H₀
  have M := morLaws formLaws A
  have M' := mapLaws formLaws A
  obtain ⟨_, Ln⟩ := lenLaws formLaws T H M M'
  exact ⟨T, fieldLaws formLaws T H fun L _ _ => chartLaws L, fun s => ⟨exists_lim M Ln s, limLaws M M' Ln s⟩⟩

end HeightLimitLattices
