import Mathlib
import AnabelianGeometry.Foundations.Valuations.ResidueExtension.Main
import AnabelianGeometry.Foundations.Valuations.InertiaLayers.ProfiniteReduction
import AnabelianGeometry.Foundations.Valuations.InertiaLayers.FiniteLayerReduction
import AnabelianGeometry.Foundations.Valuations.InertiaLayers.ClosedNormalSubgroups
import AnabelianGeometry.Foundations.Valuations.InertiaLayers.Transfer
import AnabelianGeometry.Foundations.Curves.GoodReductionLayer.FiniteIndex
import AnabelianGeometry.Foundations.Valuations.TrivialInertia.DecompositionEqInertia
import AnabelianGeometry.Foundations.Curves.GenusMonotone.ReductionBelow
import AnabelianGeometry.Foundations.Curves.UnramifiedCharacters.Main
import AnabelianGeometry.Foundations.Curves.PositiveGenusReductions.GaloisCorrespondence
import AnabelianGeometry.Foundations.Valuations.GaussPoints.TwoFieldBound
import AnabelianGeometry.Foundations.Curves.PositiveGenusReductions.Main
import AnabelianGeometry.Foundations.Curves.ReductionGenusBound.Main
import AnabelianGeometry.Foundations.Curves.PositiveGenusReductions.DecompositionConjugacy
import AnabelianGeometry.Foundations.Valuations.LayerStabilizer.Main
import AnabelianGeometry.Foundations.Curves.GoodReductionLayer.ReductionIsGood
import AnabelianGeometry.Foundations.Valuations.AbelianLayerFibre.Assembly
import AnabelianGeometry.Foundations.Valuations.AbelianLayerFibre.Extension
import AnabelianGeometry.Foundations.Valuations.AbelianLayerFibre.Fibre
import AnabelianGeometry.Foundations.Valuations.AbelianLayerFibre.GenusAssembly
import AnabelianGeometry.Foundations.Curves.AbelianHurwitz.Main
import AnabelianGeometry.Foundations.Curves.KummerGenus.Main
import AnabelianGeometry.Foundations.Valuations.GoodRingUnion.Main
import AnabelianGeometry.Foundations.FundamentalGroups.CuspGroups.EqualGeneraAssembly
import AnabelianGeometry.Foundations.FundamentalGroups.CuspGroups.FiniteLevel
import AnabelianGeometry.Foundations.FundamentalGroups.CuspGroups.Compactness
import AnabelianGeometry.Foundations.FundamentalGroups.CuspGroups.Assembly
import AnabelianGeometry.Foundations.Curves.ResidueTower.Assembly
import AnabelianGeometry.Foundations.Curves.ResidueTower.ResidueCurve
import AnabelianGeometry.Foundations.Curves.ResidueTower.Algebraic
import AnabelianGeometry.Foundations.FundamentalGroups.SpecializationMap.LayerResidueGalois
import AnabelianGeometry.Foundations.FundamentalGroups.SpecializationMap.Main
import AnabelianGeometry.Foundations.FundamentalGroups.SpecializationInjective.Main
import AnabelianGeometry.Foundations.Assembly.GoodReductionRankOne.Part03
import AnabelianGeometry.Foundations.FundamentalGroups.CuspGroups.Hurwitz

noncomputable section

namespace PadicSections
namespace G

theorem grdOne2R1_of_unr (hUnr : LayerResidueExtensionUnramified) : DecompositionImageCardLe :=
  GrdR1Glue_main profiniteImageBoundFromOpenQuotients_holds (decompositionImageBoundFiniteLayer_of_abelianLayer GrdR1Trans_holds (layer_decomposition_bound_of_residue_unramified hUnr))

theorem grdOne2R4_of_unr (hUnr : LayerResidueExtensionUnramified) : GoodReductionGeneraSumEq :=
  goodReductionGeneraSumEq_of_twoFieldBound GrdOne2D2_holds GrdOne2A0_holds GrdOne2R4Conj_holds
    (layerTwoFieldBound_of_freeAction_of_index GrdOne2R4HeartTwo_holds GrdOne2R4Cnt_holds
      (movesRingsOffDecompositionClosure_of_reduction_lemmas decomposition_eq_inertia_of_no_reduction reduction_descends_to_sublayer (grdOne2R1_of_unr hUnr) GrdOne2A0_holds))
    (grdOne2R1_of_unr hUnr)

theorem grdOne2StabF_of_unr (hUnr : LayerResidueExtensionUnramified) : StableRingGoodOnFiniteLayers :=
  grdOne2StabFRest_of GrdOne2A0_holds (grdOne2R1_of_unr hUnr) layerReductionIsGood_holds

theorem grdOne2Abv_of_unr (hUnr : LayerResidueExtensionUnramified) (hGR : GoodRingResidueExtension) : GoodRingsAboveInUnramifiedLayer :=
  grdOne2Abv_of GrdOne2R4Cnt_holds (grdOne2R4_of_unr hUnr) GrdOne2AbvExt_holds GrdOne2AbvFib_holds
    (grdOne2AbvGen_of hGR unramifiedAbelianHurwitz_holds)

theorem grdOne2Union_of_unr (hUnr : LayerResidueExtensionUnramified) (hGR : GoodRingResidueExtension) : ExistsRingGoodOnPositiveGenusLayers :=
  existsRingGoodOnPositiveGenusLayers_of_uniqueReduction (grdOne2R5_of (finiteLayerUniqueGoodReduction_of_hurwitz grdOne2N0_holds unramifiedLayerHurwitz_holds
    (grdOne2Abv_of_unr hUnr hGR) goodRingBelowUnramifiedLayer_holds (grdOne2R4_of_unr hUnr)))

theorem grdOne2Cusp_of_unr (hUnr : LayerResidueExtensionUnramified) (hFH : HurwitzCyclicLayerStep) : ReducedSurjectionCuspGroups :=
  cuspReduction_of_cuspLabelled (cuspLabelled_of_cuspFiniteLevel (cuspFiniteLevel_of_hurwitz_of_genus_eq hFH
    (of_stabF (grdOne2StabF_of_unr hUnr))))

theorem grdOne2a1_of_unr (hUnr : LayerResidueExtensionUnramified) (hPl : LayerResidueUnramifiedOffPlaces) : ResidueFieldLeReducedTower :=
  residueTowerFields_of_funField_of_places (residueCurve_isFunField_of_stable (grdOne2StabF_of_unr hUnr)) residueClosure_isAlgebraic
    layer_residue_galois_prime_power_degree hPl

theorem of_four (hUnr : LayerResidueExtensionUnramified) (hGR : GoodRingResidueExtension)
    (hFH : HurwitzCyclicLayerStep) (hPl : LayerResidueUnramifiedOffPlaces) : RankOneGoodReductionOfPicTorsion :=
  of_open5 (grdOne2StabF_of_unr hUnr) (grdOne2Union_of_unr hUnr hGR) unramifiedLayerHurwitz_holds
    (grdOne2Abv_of_unr hUnr hGR) (grdOne2R4_of_unr hUnr) (grdOne2a1_of_unr hUnr hPl)
    exists_specialization_hom (grdOne2Cusp_of_unr hUnr hFH) reducedSurjectionHasInverse_holds

theorem rankOneGoodReductionOfPicTorsion_of_residue (hUnr : LayerResidueExtensionUnramified) (hGR : GoodRingResidueExtension) (hPl : LayerResidueUnramifiedOffPlaces) :
    RankOneGoodReductionOfPicTorsion :=
  of_four hUnr hGR hurwitzCyclicLayerStep_holds hPl

end G
end PadicSections
