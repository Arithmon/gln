import Mathlib
import AnabelianGeometry.Foundations.Curves.GoodReduction.EqualCharacteristic
import AnabelianGeometry.Foundations.FundamentalGroups.PointPushing.Main
import AnabelianGeometry.Foundations.FundamentalGroups.PointPushing.KrullConjugation
import AnabelianGeometry.Foundations.FundamentalGroups.PointPushing.AutomorphismExtension
import AnabelianGeometry.Foundations.FundamentalGroups.PointPushing.InvariantValuationExtension
import AnabelianGeometry.Foundations.FundamentalGroups.PointPushing.RestrictionOpen
import AnabelianGeometry.Foundations.FundamentalGroups.PointPushing.LowerTowerStable
import AnabelianGeometry.Foundations.FundamentalGroups.PointPushing.FunctionFieldStable
import AnabelianGeometry.Foundations.FundamentalGroups.FrobeniusTowerStability.Main
import AnabelianGeometry.Foundations.FundamentalGroups.PointPushing.FrobeniusOnInertia
import AnabelianGeometry.Foundations.FundamentalGroups.PointPushingCusps.CuspTransport
import AnabelianGeometry.Foundations.FundamentalGroups.PointPushingCusps.InertiaSurjective
import AnabelianGeometry.Foundations.FundamentalGroups.PointPushingCusps.CuspLifting
import AnabelianGeometry.Foundations.FundamentalGroups.PointPushingCusps.GenericPlaceUnramified
import AnabelianGeometry.Foundations.FundamentalGroups.PointPushingCusps.CuspLiftingHypothesis
import AnabelianGeometry.Foundations.Curves.ConstantReduction.Main
import AnabelianGeometry.Foundations.FieldTheory.AutomorphismExtension.Main
import AnabelianGeometry.Foundations.Assembly.OuterActionFactoring.Part03
import AnabelianGeometry.Foundations.FundamentalGroups.OuterActionFactoring.GaloisFixedFieldInTower
import AnabelianGeometry.Foundations.FundamentalGroups.OuterActionFactoring.FrattiniVanishingCharacters
import AnabelianGeometry.Foundations.FieldTheory.ConjugationContinuity.Main
import AnabelianGeometry.Foundations.Valuations.GaussValuationInvariance.Theorem
import AnabelianGeometry.Foundations.Valuations.TowerPlaces.Main
import AnabelianGeometry.Foundations.FundamentalGroups.TowerReduction.Main
import AnabelianGeometry.Foundations.FundamentalGroups.TowerEmbedding.Main
import AnabelianGeometry.Foundations.Valuations.RingOverPlace.Main
import AnabelianGeometry.Foundations.Curves.GoodReduction.BaseExtension
import AnabelianGeometry.Foundations.Curves.GoodReduction.ResidueAutomorphismMain
import AnabelianGeometry.Foundations.FundamentalGroups.GenericTower.GaloisStatements

namespace PadicSections
namespace G

theorem frobeniusPush_of_reduction (hgen : GenusInvariantUnderConstantExtension) (hL : DivisibleDivisorFunctionLifting) (hPl : TowerPlaceReduction)
    (hJ : LiftConjPreservesCharOnJ) (hIoD : EmbeddedLayerLinearlyDisjoint) (hSep : InertiaGroupsSeparated) (hFg : TowerGroupTopologicallyFG)
    (hFC : FrobeniusOnCanonicalGenerator) : frobeniusPush := by
  obtain ⟨hRP, hRU, -⟩ := F0_holds
  have hC3 : ConstantReductionRankOne := constantCurve_goodReduction_of_genus_invariant hgen hRP hRU
  obtain ⟨hLim, hBase⟩ := towerReduction_and_base_of_lifting hgen hL hPl
  have hIo : TowerEmbeddingExists := towerEmbedding_of_reduction_inputs hgen hRP hRU hBase
  have hPt : TowerPlacesOverPoints := tower_places_of_linearDisjoint hIoD
  have hExt : TowerAutomorphismExtension := automorphismExtension_of_embedding_of_points hIo hPt
  have hFac : TrivialLiftActsInner := innerAction_of_split_frattini (proLFinitelyGenerated_and_towerGaloisProperty hIo hLim hC3 hFg).1 hJ
    (conj_lift_fixes_characters_trivial_on_kernel hExt) towerGaloisProperty_main hExt hLim hC3
  exact point_push_of_parts krull_conj_homeomorph_holds ringAut_extends_to_algClosed_holds stable_valuationSubring_extension_holds
    frobenius_keeps_lower_tower_holds upper_galois_keeps_lower_tower_holds aut_keeps_function_field_holds
    (frobenius_on_generic_inertia_of_conj_of_generator krull_conj_homeomorph_holds hFC)
    (cusp_moves_of_keeps_function_field aut_keeps_function_field_holds)
    (cusp_reduction_of_ext_of_place_conj towerUnramifiedOutside_holds hSep hExt hPt)
    (cusp_inertia_lifting_of_fixes_of_moves genericInertiaFixesLowerTower_main (inertiaOverSetMovesLowerTower_main hSep))
    restriction_isOpen_subgroup_holds hFC
    constantFieldExtension_exists hC3 hExt residueAutomorphismInduced_holds₂ hFac (liftContinuity_of_extension hExt) gaussRing_preserved hPt hLim
    hIo rank_one_over_place

end G
end PadicSections
