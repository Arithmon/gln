import Reciprocity.RegularWeight.GaloisRepresentations.PreliminaryField.CharacterKernelField
import Reciprocity.RegularWeight.Lattices.IntegralStructures.HighestWeightLattices
import Reciprocity.RegularWeight.AutomorphicForms.AutomorphyLifting.CMFieldStatements
import Reciprocity.RegularWeight.HeckeAlgebras.TaylorWilesLevel.ProductLevels
import Reciprocity.RegularWeight.AutomorphicForms.AutomorphyLifting.HodgeTateWeightComparison
import Reciprocity.RegularWeight.GroupTheory.Characters.Division
import Reciprocity.RegularWeight.AutomorphicForms.GeneralLinearCohomology.Main
import Reciprocity.RegularWeight.HomologicalAlgebra.FiniteType.ChainComplexComparison
import Reciprocity.RegularWeight.Families.ChangeOfWeight.EndpointStatements
import Reciprocity.RegularWeight.Families.ChangeOfWeight.BaseAndSteps
import Reciprocity.RegularWeight.Families.ChangeOfWeight.Endpoint
import Reciprocity.RegularWeight.Families.ChangeOfWeight.UltraproductPowers
import Reciprocity.RegularWeight.Families.Patching.PrimeUniqueness
import Reciprocity.RegularWeight.Families.Patching.TorsionFreeFiniteness
import Reciprocity.RegularWeight.Algebra.CompleteLocalRings.IntegralLocalization
import Reciprocity.RegularWeight.Families.ChangeOfWeight.CoefficientFunctor
import Reciprocity.RegularWeight.Families.Patching.AutomorphicSide
import Reciprocity.RegularWeight.GaloisRepresentations.WeightChains.Main
import Reciprocity.RegularWeight.Families.WeightChange.StepRing
import Reciprocity.RegularWeight.Families.GenericRoots.ClassicalWeightFiniteness
namespace ReciprocityAssembly
open ChangeOfWeight
structure WeightChangeLevel : Prop where
  fr : ReciprocityAssembly.A.FrPre
  rdy : T.ReadyEx
  ring : WeightChangeSteps.T.RingEx
  step : WeightChangeSteps.T.StepEx
  gal : T.GalOfB
  loc : WeightChangeSteps.T.LocInY
  seed : T.SeedOfB
  fin : T.EndOfB
theorem setY_of_weightChangeLevel (y : WeightChangeLevel) : T.WeightChangeSetupExists := T.setOfHolds y.rdy y.ring y.step y.gal (locOfB_of y.loc) y.seed y.fin
theorem coreY_of_weightChangeLevel (g : RegularReciprocity.W0.GaloisRepOfForms False) (y : WeightChangeLevel) : T.WeightChangeOverFinalField :=
  T.coreYOfHolds (setY_of_weightChangeLevel y) KillingAfterLocalization.seedGoodHolds primeUniqueness_holds T.weightChange_end_holds oneDegFHolds oneGlueHolds (oneGoodHolds eulHolds)
    classicalFibre_holds IntegralDuality.topC_holds NormFunctor.C.endG_holds₂ AutomorphicCohomology.a2o_holds (NormFunctor.C.galAeM g)
theorem changeOfWeight_of_weightChangeLevel (g : RegularReciprocity.W0.GaloisRepOfForms False) (y : WeightChangeLevel) : T.LiftingWithWeightChange :=
  NormFunctor.C.pTwoCM (FramedDeformation.galoisSetting_of_stepCongruent fun l _ => PeriodModule.rdyEx l) (coreY_of_weightChangeLevel g y) NormFunctor.C.lattice_over_common_field_exists NormFunctor.C.psiExM WeightedShifting.traceEqOfEqOffCharacterKernel_holds y.fr
end ReciprocityAssembly
