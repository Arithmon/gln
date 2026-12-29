import AnabelianGeometry.AbsoluteGrothendieckConjecture.ProcyclicMoments.FamilyStatement
import AnabelianGeometry.AbsoluteGrothendieckConjecture.ProcyclicMoments.WeightedBounds.Main
import AnabelianGeometry.AbsoluteGrothendieckConjecture.ProcyclicMoments.LatticeSliceGrowth.Theorem
import AnabelianGeometry.AbsoluteGrothendieckConjecture.ProcyclicMoments.Examples.HaarMeasure
import AnabelianGeometry.AbsoluteGrothendieckConjecture.ProcyclicMoments.Examples.HaarPlane
import AnabelianGeometry.AbsoluteGrothendieckConjecture.ProcyclicMoments.Presentations.Main
import AnabelianGeometry.AbsoluteGrothendieckConjecture.ProcyclicMoments.Presentations.PowerTrivialModNormal
import AnabelianGeometry.AbsoluteGrothendieckConjecture.ProcyclicMoments.ChartLinearAlgebra.NonEigenvectorLevel
import AnabelianGeometry.AbsoluteGrothendieckConjecture.ProcyclicMoments.ChartLinearAlgebra.AdaptedRows
import AnabelianGeometry.AbsoluteGrothendieckConjecture.ProcyclicMoments.ChartLinearAlgebra.MatrixPowers
import AnabelianGeometry.AbsoluteGrothendieckConjecture.ProcyclicMoments.ChartLinearAlgebra.ClosedLattice
import AnabelianGeometry.AbsoluteGrothendieckConjecture.ProcyclicMoments.GrowthDescent.OrderOneVanishingShort
import AnabelianGeometry.AbsoluteGrothendieckConjecture.ProcyclicMoments.GrowthDescent.OrderOneBoundStatements
import AnabelianGeometry.AbsoluteGrothendieckConjecture.ProcyclicMoments.OrbitBound.Freeness
import AnabelianGeometry.AbsoluteGrothendieckConjecture.ProcyclicMoments.HeisenbergFreeness.Main
import AnabelianGeometry.AbsoluteGrothendieckConjecture.ProcyclicMoments.OrbitSums.Main
import AnabelianGeometry.AbsoluteGrothendieckConjecture.ProcyclicMoments.RootsOfUnityNorms.Main
import AnabelianGeometry.AbsoluteGrothendieckConjecture.ProcyclicMoments.RootsOfUnityNorms.ProductLowerBound
import AnabelianGeometry.AbsoluteGrothendieckConjecture.ProcyclicMoments.GrowthOrderBound.Main
import AnabelianGeometry.AbsoluteGrothendieckConjecture.ProcyclicMoments.GrowthOrderBound.CoefficientBound
import AnabelianGeometry.AbsoluteGrothendieckConjecture.ProcyclicMoments.GrowthDescent.OrderOneBound
import AnabelianGeometry.AbsoluteGrothendieckConjecture.ProcyclicMoments.OrbitBound.Main
import AnabelianGeometry.AbsoluteGrothendieckConjecture.ProcyclicMoments.RankTwoExample.Main
import AnabelianGeometry.AbsoluteGrothendieckConjecture.ProcyclicMoments.OrderOneVanishing.Main
import AnabelianGeometry.AbsoluteGrothendieckConjecture.ProcyclicMoments.GrowthDescent.FamilyWithoutRank

namespace AbsoluteGrothendieck.ScaledProcyclicMoments
open AbsoluteGrothendieck.SecondMomentDistributions AbsoluteGrothendieck.SecondMomentModules
variable (p : ℕ) [Fact p.Prime]

theorem weightedBoundLemma_holds : WeightedBoundLemma p := W.w_main (p := p)

theorem latticePass_procyclic : LatticePass p := LatticeSliceGrowth.latticePass_holds (p := p)

theorem orderOneCellMassBound_holds : OrderOneCellMassBound p := O.o_of_o2 (p := p) (O.o2_main (p := p))

theorem haarMeasureInstance_holds : HaarMeasureInstance p := Inst.inst_W (p := p)

theorem w27_PC_Inst : PC_Inst_Stmt p := Inst.inst_PC (p := p)

theorem haarRankTwoExample_procyclic : HaarRankTwoExample p := RankTwoAbelianExample.haarRankTwoExample_holds p

theorem presentationAbelianHeisenberg_procyclic : PresentationAbelianisationHeisenberg p := Presentations₂.presentationAbelianHeisenberg_holds (p := p)

theorem order_one_bound_at_primitive_points : GrowthDescent.P1_Cut p := GrowthDescent.p1_of_orbit (p := p) (P1.orbit_main (p := p))

theorem picardReductionImplication_of_vanishing (hS : GrowthDescent.S_Cut p) : ProcyclicMomentsTheorem p :=
  GrowthDescent.picardReductionImplication_of_momentVanishingWithoutRank (p := p) (GrowthDescent.momentVanishingWithoutRank_of_nonEigenvectorSetOpen (p := p) (orderOneCellMassBound_holds p) (order_one_bound_at_primitive_points p) hS (ChartLinearAlgebra.closed_lat (p := p)))

theorem momentVanishingWithoutRank_of_vanishing (hS : GrowthDescent.S_Cut p) : MomentVanishingWithoutRank p :=
  GrowthDescent.momentVanishingWithoutRank_of_nonEigenvectorSetOpen (p := p) (orderOneCellMassBound_holds p) (order_one_bound_at_primitive_points p) hS (ChartLinearAlgebra.closed_lat (p := p))

theorem automorphismFamilyMoments_of_vanishing (hS : GrowthDescent.S_Cut p) : AutomorphismFamilyMoments p :=
  GrowthDescent.familyVanishing_of_short (p := p) (orderOneCellMassBound_holds p) (order_one_bound_at_primitive_points p) hS (ChartLinearAlgebra.closed_lat (p := p))

theorem picardReductionImplication_of_order_one (hO : OrderOneCellMassBound p) (hP1 : GrowthDescent.P1_Cut p) (hS : GrowthDescent.S_Cut p) : ProcyclicMomentsTheorem p :=
  GrowthDescent.picardReductionImplication_of_momentVanishingWithoutRank (p := p) (GrowthDescent.momentVanishingWithoutRank_of_nonEigenvectorSetOpen (p := p) hO hP1 hS (ChartLinearAlgebra.closed_lat (p := p)))

theorem momentVanishingWithoutRank_of_order_one (hO : OrderOneCellMassBound p) (hP1 : GrowthDescent.P1_Cut p) (hS : GrowthDescent.S_Cut p) : MomentVanishingWithoutRank p :=
  GrowthDescent.momentVanishingWithoutRank_of_nonEigenvectorSetOpen (p := p) hO hP1 hS (ChartLinearAlgebra.closed_lat (p := p))

theorem automorphismFamilyMoments_of_order_one (hO : OrderOneCellMassBound p) (hP1 : GrowthDescent.P1_Cut p) (hS : GrowthDescent.S_Cut p) : AutomorphismFamilyMoments p :=
  GrowthDescent.familyVanishing_of_short (p := p) hO hP1 hS (ChartLinearAlgebra.closed_lat (p := p))

theorem vanishing_near_primitive_non_eigenvector : GrowthDescent.S_Cut p := S.s_main (p := p)

theorem picardReductionImplication_holds₂ : ProcyclicMomentsTheorem p := picardReductionImplication_of_vanishing p (vanishing_near_primitive_non_eigenvector p)

theorem momentVanishingWithoutRank_holds : MomentVanishingWithoutRank p := momentVanishingWithoutRank_of_vanishing p (vanishing_near_primitive_non_eigenvector p)

theorem automorphismFamilyMoments_holds : AutomorphismFamilyMoments p := automorphismFamilyMoments_of_vanishing p (vanishing_near_primitive_non_eigenvector p)

theorem proPresentationAbelianHeisenberg_holds : ProPresentationAbelianisationHeisenberg p := fun _F _ _ _ _ _ _ φ _ hPro hP => Presentations₂.abelian_heisenberg_powerNearlyFixesHoms_of_presentation p φ hPro hP

theorem familyVanishingWithoutRank_holds : FamilyVanishingWithoutRank p :=
  GrowthDescent.familyVanishingWithoutRank_of_short (p := p) (orderOneCellMassBound_holds p) (order_one_bound_at_primitive_points p) (vanishing_near_primitive_non_eigenvector p) (ChartLinearAlgebra.closed_lat (p := p))

end AbsoluteGrothendieck.ScaledProcyclicMoments
