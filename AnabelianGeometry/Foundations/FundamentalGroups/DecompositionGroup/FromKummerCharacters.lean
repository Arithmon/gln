import Mathlib
import AnabelianGeometry.Foundations.FundamentalGroups.DecompositionGroup.FromKummerStep
import AnabelianGeometry.Foundations.FieldTheory.KummerStep.KummerOnLine
import AnabelianGeometry.Foundations.FieldTheory.KummerStep.Irreducible
import AnabelianGeometry.Foundations.FieldTheory.KummerStep.Character
import AnabelianGeometry.Foundations.FieldTheory.KummerStep.ZeroExponents
import AnabelianGeometry.Foundations.Valuations.GaussRing.Existence

noncomputable section

namespace PadicSections
namespace G

theorem existsKummerGeneratorIrreducible_of_kuC (hKu : ChainFixerCharacterIsKummer) : ExistsKummerGeneratorIrreducible :=
  existsKummerGeneratorIrreducible_of indexPrimeSubgroupIsCharacterKernel_holds (towerCharacterIsKummer_of hKu) reducedKummerPolynomialIrreducible_holds existsPrimitiveRootAtGoodPlace_holds

theorem decompositionGroupEqTop_of_kuC (hKu : ChainFixerCharacterIsKummer) : DecompositionGroupEqTop := decompositionGroupEqTop_of_step (existsKummerGeneratorIrreducible_of_kuC hKu)

theorem existsSpecialisationDatum_of_kuC (hKu : ChainFixerCharacterIsKummer) (hL : ReducedTowerLeResidueRange) (hO : ReductionContinuousSurjective) (hH : SurjectiveReductionIsIsomorphism) :
    ExistsSpecialisationDatum :=
  existsSpecialisationDatum_of existsGaussData_holds hL (decompositionGroupEqTop_of_kuC hKu) hO hH

end G
end PadicSections
