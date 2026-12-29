import Mathlib
import AnabelianGeometry.Foundations.Curves.ReductionGenusBound.OneFunctionField
import AnabelianGeometry.Foundations.Curves.ReductionGenusBound.ConnectedClasses
import AnabelianGeometry.Foundations.Curves.ReductionGenusBound.TransitiveRelation
import AnabelianGeometry.Foundations.Curves.ReductionGenusBound.NonconstantLift
import AnabelianGeometry.Foundations.Curves.SeparatingFunction.Main
import AnabelianGeometry.Foundations.Valuations.ReductionData.Main
import AnabelianGeometry.Foundations.Valuations.TowerPlaces.SeparatingElement
import AnabelianGeometry.Foundations.Curves.ReductionGenusBound.ReductionGenus
import AnabelianGeometry.Foundations.Curves.ReductionGenusBound.LayerFunctionField

noncomputable section

namespace PadicSections
namespace G

open B Classical

theorem grdOne2D2_of (hB : GenusLowerBoundFromReductions) (hCc : ReductionGraphConnected) : GoodReductionGenusSumLe := by
  have hCore := grdOne2D2Core_of hB hCc GrdNineD_holds GrdDataEx_holds grdOne2D2Comb_holds
    grdOne2D2Rel_holds grdOne2D2Lift_holds grdOne2D2Gen_holds
  intro hP p l n g hp hl hpl k₁ L A _ _ _ _ _ _ _ hfin S hC hG O hO hIn N hN gN hg m w hw gs hgs
  letI := (grdOneIota (k₁ := k₁) N).toAlgebra
  have hF : IsFunField k₁ N := grdOne2D2Fun_holds k₁ L _ hC.1 N hN
  obtain ⟨z₀, ht, hs⟩ := exists_separating_transcendental₂ hF
  have hset : GrdSet (k₁ := k₁) p z₀ := ⟨inferInstance, hp, inferInstance, hfin, hF, ht, hs⟩
  exact hCore k₁ N p O z₀ hset hO gN hg m w hw gs hgs

end G
end PadicSections
