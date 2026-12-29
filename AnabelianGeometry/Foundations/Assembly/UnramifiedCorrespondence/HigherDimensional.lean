import AnabelianGeometry.Foundations.Assembly.UnramifiedCorrespondence.HigherDimensionalDefs
import AnabelianGeometry.Foundations.GaloisRepresentations.FrobeniusPoints.Main
import AnabelianGeometry.Foundations.EtaleCohomology.MeanValue.Main
import AnabelianGeometry.Foundations.GaloisRepresentations.Weights.RealSystems
import AnabelianGeometry.Foundations.GaloisRepresentations.Weights.RealSystemsOnCurves
import AnabelianGeometry.Foundations.EtaleCohomology.LocalSystems.RankOne
import AnabelianGeometry.Foundations.GaloisRepresentations.Chebotarev.Equidistribution
import AnabelianGeometry.Foundations.GaloisRepresentations.Chebotarev.Main
import AnabelianGeometry.Foundations.GaloisRepresentations.RankOne.Normalization
import AnabelianGeometry.Foundations.GaloisRepresentations.RankOne.Determinant
import AnabelianGeometry.Foundations.EtaleCohomology.Pushforward.Main
import AnabelianGeometry.Foundations.EtaleCohomology.Pushforward.Finite
import AnabelianGeometry.Foundations.EtaleCohomology.LocalSystems.Restriction
import AnabelianGeometry.Foundations.GaloisRepresentations.FrobeniusPoints.Pullback
import AnabelianGeometry.Foundations.GaloisRepresentations.Chebotarev.ArtinCharacters
import AnabelianGeometry.Foundations.FundamentalGroups.DrinfeldLemma.Main
import AnabelianGeometry.Foundations.GaloisRepresentations.CharacterIndependence.Main
import AnabelianGeometry.Foundations.RepresentationTheory.CliffordTheory.LisseSystems
import AnabelianGeometry.Foundations.RepresentationTheory.CliffordTheory.Main
import AnabelianGeometry.Foundations.EtaleCohomology.LocalSystems.Stratification
import AnabelianGeometry.Foundations.GaloisRepresentations.Weights.TraceLinearity
import AnabelianGeometry.Foundations.GaloisRepresentations.Monodromy.TensorFactorization
namespace PadicSections.G.FunctionFieldLanglands
open LocalSystemEquidistribution in
theorem higherDimensionalFacts_of (p : PushforwardRelDimOne) (r : Res) : HigherDimensionalFacts := by
  have k := weightZeroRankOne_of_pushforward p r
  have c := realSystemsOnCurves_of_weightZeroRankOne p k
  have e := real_of pts_holds p r c k
  have m := mean_of pts_holds p r e
  have c2 : ChebotarevPositiveProportion := chebotarev_equidistribution m
  have ch := cheb_of c2
  have n := LocalSystemEquidistribution.nrm_of k
  exact ⟨pts_holds, pull_holds, artin_teichmullerTraceCharacters_holds, localSystemRestriction_holds, k, c, m, c2, ch, n,
    rPush_of pts_holds str_holds lin_holds localSystemRestriction_holds finite_pushforward_holds p e n (det_of k),
    characterIndependence_of_chebotarev pts_holds localSystemRestriction_holds ch, clifford_of_rank_one_of_restriction pts_holds localSystemRestriction_holds k clifford_holds, rig_of pts_holds ch n CompactMatrixGroups.fac_holds⟩
end PadicSections.G.FunctionFieldLanglands
