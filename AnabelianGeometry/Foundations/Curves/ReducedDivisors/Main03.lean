import Mathlib
import AnabelianGeometry.Foundations.Curves.FibreDifference.DivisiblePicard
import AnabelianGeometry.Foundations.Curves.DifferentialForms.Main
import AnabelianGeometry.Foundations.Curves.ReducedDivisors.Perturbation
import AnabelianGeometry.Foundations.Curves.ReducedDivisors.Statement02
import AnabelianGeometry.Foundations.Curves.ReducedDivisors.Residue
import AnabelianGeometry.Foundations.Curves.ReducedDivisors.Rank
import AnabelianGeometry.Foundations.Curves.ReducedDivisors.GeneralPerturbation
import AnabelianGeometry.Foundations.Curves.DegreeZeroClasses.BaseCase
import AnabelianGeometry.Foundations.Curves.DegreeZeroClasses.Finiteness
import AnabelianGeometry.Foundations.Curves.DifferentialForms.Perturbation
import AnabelianGeometry.Foundations.Curves.Residues.Main
import AnabelianGeometry.Foundations.Curves.DifferentialForms.Rank
import AnabelianGeometry.Foundations.Curves.DifferentialForms.GeneralFunction
import AnabelianGeometry.Foundations.Curves.MovingDivisors.ReducedDivisorExistence
import AnabelianGeometry.Foundations.Curves.MovingDivisors.Finiteness
import AnabelianGeometry.Foundations.Curves.Curves.RiemannRoch.Main02
import AnabelianGeometry.Foundations.CurvesGoodReduction.Curves.BasicProperties
import AnabelianGeometry.Foundations.Curves.LinearSystems.GeneralReducedMember

namespace PadicSections
namespace G
open PadicSections.B PadicSections.O PadicSections.V

theorem sa_mOut_holds : GenericPerturbationExists :=
  SaMOut_of perturbationKernelCoefficients_holds residueFormVanishes_holds existsNondegenerateResidueForm_holds finitelyManyBadPerturbations_holds sum_residues_eq_zero exists_residue_maps

theorem goodDivisorSetsNonempty_holds : GoodDivisorSetsNonempty := goodDivisorSetsNonempty_of CBaseT_base generalReducedMember_holds

theorem sa_oFin_of (hJ : PolynomialDescriptionOfConditions) : CommonReducedMemberExists :=
  commonReducedMemberExists_holds hJ generalReducedMember_holds (fun p k F _ _ _ hs => by
    haveI := hs.1
    exact (CBaseT_base k F hs.2.2.2.2).2.2.2.1)

end G
end PadicSections
