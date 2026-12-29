import Mathlib
import AnabelianGeometry.Foundations.Curves.GoodReductionRankOne.StableRing
import AnabelianGeometry.Foundations.Curves.GoodReductionRankOne.Exhaustion
import AnabelianGeometry.Foundations.Curves.GoodReductionRankOne.Conjugation
import AnabelianGeometry.Foundations.Curves.GoodReductionRankOne.CofinalLayers
import AnabelianGeometry.Foundations.Curves.GoodReductionRankOne.UniqueGoodRing
import AnabelianGeometry.Foundations.Curves.GoodReductionRankOne.ReducedTower
import AnabelianGeometry.Foundations.Curves.GoodReduction.GroupHypothesisTransport
import AnabelianGeometry.Foundations.Curves.GoodReductionRankOne.ReductionHomomorphism

noncomputable section

namespace PadicSections
namespace G

theorem of_open3 (hSt : StableRingGoodOnFiniteLayers) (hUn : ExistsRingGoodOnPositiveGenusLayers) (hN0 : UnramifiedLayerFinite)
    (hurwitzStatement : UnramifiedLayerHurwitz) (hAbv : GoodRingsAboveInUnramifiedLayer) (hBel : GoodRingBelowUnramifiedLayer) (hR4 : GoodReductionGeneraSumEq)
    (ha1 : ResidueFieldLeReducedTower) (hb : ReducedGroupSurjection) (hc : ReducedSurjectionCuspGroups) (ha3 : ReducedSurjectionHasInverse) :
    RankOneGoodReductionOfPicTorsion :=
  rankOneGoodReductionOfPicTorsion_of_reducedTower cyclicQuotientCountsTransfer_holds towerExhaustedByFiniteLayers_holds grdOne2Cof_holds
    (grdOne2R5_of (finiteLayerUniqueGoodReduction_of_hurwitz hN0 hurwitzStatement hAbv hBel hR4)) (grdOne2Stab_of hSt) hUn grdOne2Conj_holds
    (grdOne2Tail_of (reducedTowerOfStableRing_of_surjection ha1 hb hc ha3))

end G
end PadicSections
