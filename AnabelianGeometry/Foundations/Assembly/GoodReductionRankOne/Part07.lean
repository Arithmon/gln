import Mathlib
import AnabelianGeometry.Foundations.Assembly.GoodReductionRankOne.Part06
import AnabelianGeometry.Foundations.Curves.ResidueTower.PlacesAssembly
import AnabelianGeometry.Foundations.Valuations.ResiduePlaceStabilizer.Assembly
import AnabelianGeometry.Foundations.Valuations.ResiduePlaceStabilizer.Conjugacy
import AnabelianGeometry.Foundations.Curves.ResidueUnramified.Assembly
import AnabelianGeometry.Foundations.Curves.ResidueUnramified.FixedPlaceAssembly
import AnabelianGeometry.Foundations.Curves.ResidueUnramified.LayerInertia
import AnabelianGeometry.Foundations.FundamentalGroups.SpecializationMap.GaloisGroupIso

noncomputable section

namespace PadicSections
namespace G

theorem layerResidueUnramifiedOffPlaces_of_countEq (hAb : ResiduePlaceStabilizerCommutative) (hE : ReductionFixedPlacesCountEq)
    (hI : ReductionFixedPlacesCountEqAtCusp) : LayerResidueUnramifiedOffPlaces :=
  residueTowerPlaces_of_short cuspGroupStabilizesResiduePlace_holds
    (reducedCusps_injective_of_conj_of_comm residuePlaces_conjugate hAb)
    (layerResidueUnramifiedOffCuspPlaces_of_fixedPlaces (fixedPlaces_below_reducedCusps grdOneT1Phi_holds
      (residueCurve_isFunField_of_stable grdOne2StabF_holds) layer_fixedPlaces_over_cusps hE hI
      (reducedCusps_injective_of_conj_of_comm residuePlaces_conjugate hAb)))

theorem towerGoodReduction_of_countEq (hAb : ResiduePlaceStabilizerCommutative) (hE : ReductionFixedPlacesCountEq)
    (hI : ReductionFixedPlacesCountEqAtCusp) : TowerGoodReductionWithCounts :=
  towerGoodReduction_of_layerResidueUnramified (layerResidueUnramifiedOffPlaces_of_countEq hAb hE hI)

end G
end PadicSections
