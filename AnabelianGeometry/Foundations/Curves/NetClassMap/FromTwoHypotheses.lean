import Mathlib
import AnabelianGeometry.Foundations.Curves.NetClassMap.FromAllHypotheses
import AnabelianGeometry.Foundations.Curves.Nets.Main
import AnabelianGeometry.Foundations.Curves.GoodTriples.Main
import AnabelianGeometry.Foundations.Curves.MovingDivisor.ClassMatching
import AnabelianGeometry.Foundations.Curves.MovingDivisor.Net
import AnabelianGeometry.Foundations.Curves.MovingDivisor.DegreeZeroMembership
import AnabelianGeometry.Foundations.Curves.MovingDivisor.LinearFormNonzero
import AnabelianGeometry.Foundations.Curves.MovingDivisor.ConditionAtPlace
import AnabelianGeometry.Foundations.Curves.MovingDivisor.FiniteFibers

namespace PadicSections
namespace G

theorem fibreDifferenceConclusion_of_movingPointsCommonClass (p l n : ℕ) (hVB : VBlockOut) (hO2 : MovingPointsCommonClass) (h1 : IndexBihomPolynomials) : FibreDifferenceConclusion p l n :=
  core_of_inputs p l n (fun k F _ _ _ => PadicSections.netExistsOddChar_holds k F p) bihomogeneous_criterion_holds hVB hO2 movingClassesMatch_holds
    netNoBihomPrime_holds movingClassDegreeZero_holds evaluationFormNonzeroAlmostAll_holds h1 indexConditionAlmostAll_holds indexMeetsFinitelyMany_holds

end G
end PadicSections
