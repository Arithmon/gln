import Mathlib
import AnabelianGeometry.Foundations.Curves.MovingDivisor.CuttingPolynomials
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

theorem core_of_inputs (p l n : ℕ)
    (hN1 : ∀ (k F : Type) [Field k] [Field F] [Algebra k F], NetExistsOddChar k F p)
    (hX : BihomogeneousCriterion) (hVB : VBlockOut) (hO2 : MovingPointsCommonClass)
    (hM : MovingClassesMatch) (hN : NetNoBihomPrime) (hA : MovingClassDegreeZero) (hE : EvaluationFormNonzeroAlmostAll)
    (h1 : IndexBihomPolynomials) (h2 : IndexConditionAlmostAll) (hf : IndexMeetsFinitelyMany) : FibreDifferenceConclusion p l n :=
  core_of_eq p l n <| coreEq_of p l n hN1 netLevelSubgroupLemma_holds netMapDegreeZero_holds (netLevelSetClosed_of_bihomogeneousCriterion hX)
    (finiteClassStabilizer_of_inputs hVB hO2)
    (e3Vals_of (netKeyRelation_of_combinatorial_step e2Claim_holds netMapDegreeZero_holds netReducedOfDenominator_holds netCombinatorialStep_holds
      (e3Setup_of hVB (movingPointDegreeZeroClass_of_inputs hVB hO2) funFieldHasPlace_holds degreeZeroClassesAttained_holds picZeroTorsionRepresentatives_holds
        hM evaluationVanishesFinitely_holds
        (existsBihomData_of netReducedOfDenominator_holds (netDifferenceClosed_of_polynomial hX) hN hA hE (bihomPolynomialsCutOut_of h1 h2 hf))))
      netValuesImplication_holds)
    netQuotient_holds

end G
end PadicSections
