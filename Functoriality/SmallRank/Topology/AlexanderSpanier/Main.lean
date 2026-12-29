import Functoriality.SmallRank.Topology.CompactSupportCohomology.Vanishing
import Functoriality.SmallRank.Topology.AlexanderSpanier.WilderProperty
import Functoriality.SmallRank.Topology.AlexanderSpanier.CompactlySupportedCochains
import Functoriality.SmallRank.Topology.AlexanderSpanier.EquivariantInvariance
import Functoriality.SmallRank.Topology.AlexanderSpanier.Statements
import Functoriality.SmallRank.AutomorphicForms.PGL2Cohomology.CompactCochains
import Functoriality.SmallRank.AutomorphicForms.PGL2Cohomology.TopDegreeFiniteness
import Functoriality.SmallRank.HeckeAlgebras.BianchiHomology.HeckeKernels
namespace ArithmeticGroupCohomology
namespace Top
theorem poincareDualityHomology_holds₂ : PoincareDualityHomology₂ := poincareDualityHomology_of_ind ind
theorem rawFin : CompactCohomologyFinite := rawFin_of wild epsSurj geometricDatumNice₂
theorem topFinH : TopFinH := topFinH_of poincareDualityHomology_holds₂ rawFin geometricDatumNice₂
end Top
theorem topFin : TopFin := topFin_of Top.topFinH
theorem topBd : TopBd := topBd_of Top.rawBd Top.groupCohomologyComparison_holds Top.poincareDualityHomology_holds₂ Top.algDual Top.hkProp Top.geometricDatumNice₂
end ArithmeticGroupCohomology
