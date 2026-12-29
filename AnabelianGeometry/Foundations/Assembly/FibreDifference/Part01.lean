import Mathlib
import AnabelianGeometry.Foundations.Curves.FibreDifference.DivisiblePicard
import AnabelianGeometry.Foundations.Curves.NetClassMap.FromAllHypotheses
import AnabelianGeometry.Foundations.Curves.FibreDifference.DefiningPolynomials
import AnabelianGeometry.Foundations.Curves.FibreDifference.ClosedSetData
import AnabelianGeometry.Foundations.Curves.FibreDifference.GeometricStatements
import AnabelianGeometry.Foundations.Curves.FibreDifference.RelationKey
import AnabelianGeometry.Foundations.Curves.FibreDifference.FiniteValuesStatement
import AnabelianGeometry.Foundations.Curves.FibreDifference.LevelSets
import AnabelianGeometry.Foundations.Curves.FibreDifference.FromKernel02
import AnabelianGeometry.Foundations.Curves.FibreDifference.Statement02
import AnabelianGeometry.Foundations.Curves.MovingPoint.Statement
import AnabelianGeometry.Foundations.Curves.DegreeZeroClasses.FamilyStatement
import AnabelianGeometry.Foundations.Curves.ReducedDivisors.Statement02
import AnabelianGeometry.Foundations.Curves.FibreDifference.ImageMembership
import AnabelianGeometry.Foundations.Curves.FibreDifference.Quotient
import AnabelianGeometry.Foundations.Curves.FibreDifference.Part01
import AnabelianGeometry.Foundations.Curves.FibreDifference.FiniteStabilizer
import AnabelianGeometry.Foundations.Curves.DivisorPullback.PlaceBelow
import AnabelianGeometry.Foundations.Curves.MovingPoint.Reduction
import AnabelianGeometry.Foundations.Curves.FibreDifference.FiniteValues
import AnabelianGeometry.Foundations.Curves.FibreDifference.MovingPoint
import AnabelianGeometry.Foundations.Curves.FibreDifference.Representatives
import AnabelianGeometry.Foundations.Curves.FibreDifference.ReductionFiniteZeros
import AnabelianGeometry.Foundations.Curves.FibreDifference.Closedness
import AnabelianGeometry.Foundations.Curves.FibreDifference.Bihomogeneous
import AnabelianGeometry.Foundations.Curves.FibreDifference.DefiningPolynomials
import AnabelianGeometry.Foundations.Curves.BihomogeneousRelation.Main
import AnabelianGeometry.Foundations.Curves.FibreDifference.NetMain
import AnabelianGeometry.Foundations.Curves.NetClassMap.Membership
import AnabelianGeometry.Foundations.Curves.NetClassMap.Quotient
import AnabelianGeometry.Foundations.Curves.NetClassMap.Part01
import AnabelianGeometry.Foundations.Curves.NetClassMap.FiniteStabilizer
import AnabelianGeometry.Foundations.Curves.NetClassMap.FiniteValues
import AnabelianGeometry.Foundations.Curves.NetClassMap.Combinatorics
import AnabelianGeometry.Foundations.Curves.NetClassMap.ReducedPoints
import AnabelianGeometry.Foundations.Curves.MovingDivisor.MovingPointClasses
import AnabelianGeometry.Foundations.Curves.MovingDivisor.Place
import AnabelianGeometry.Foundations.Curves.MovingDivisor.BaseClass
import AnabelianGeometry.Foundations.Curves.MovingDivisor.Representatives
import AnabelianGeometry.Foundations.Curves.MovingDivisor.FiniteVanishing
import AnabelianGeometry.Foundations.Curves.MovingDivisor.Closedness

namespace PadicSections
namespace G

theorem sa_core_of_inputs (p l n : ℕ)
    (hN1 : ∀ (k F : Type) [Field k] [Field F] [Algebra k F], NetExistsOddChar k F p)
    (hX : BihomogeneousCriterion) (hVB : SaVBlockOut) (hO2 : MovingFamilyClassOffLocus)
    (hM : MovingClassesMatch₂) (hN : NetPairLocusNoPrimeComponent) (hA : MovingClassDegreeZero₂) (hE : EvalFormReducesNonzero)
    (h1 : IndexBihomogeneousPolynomials) (h2 : IndexAtAlmostEveryPlace) (hf : IndexMeetsMovingPointsFinitely) : ReducedPolesTransfer p l n :=
  sa_core_of_eq p l n <| sa_coreEq_of p l n hN1 netLevelSubgroupLemma_holds netMapDegreeZero_holds₂ (netMapLocusClosed_of_bihomogeneousCriterion hX)
    (finite_stabilizer_of_classOffLocus hVB hO2)
    (sa_e3Vals_of (fibreDifference_key_relation e2Claim_holds netMapDegreeZero_holds₂ netReducedOfDenominator_holds netCombinatorialStep_holds
      (sa_e3Setup_of hVB (movingPointBaseClassExists_of_classOffLocus hVB hO2) funFieldHasPlace_holds degreeZeroClassesAttained_holds torsionRepresentativesExist_holds
        hM evalFormFiniteZeros_holds
        (sa_existsBihomData_of netReducedOfDenominator_holds (netPairLocusClosed_of_bihomogeneousCriterion hX) hN hA hE (sa_bihomPolynomialsCutOut_of h1 h2 hf))))
      fibreDifference_finite_values)
    fibreDifference_quotient

end G
end PadicSections
