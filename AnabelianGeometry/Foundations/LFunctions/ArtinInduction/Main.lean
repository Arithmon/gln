import Mathlib
import AnabelianGeometry.Foundations.LFunctions.ArtinInduction.RootsOfReduction
import AnabelianGeometry.Foundations.LFunctions.ArtinInduction.CharacterFactorisation
import AnabelianGeometry.Foundations.LFunctions.ArtinInduction.FixedField
import AnabelianGeometry.Foundations.LFunctions.ArtinInduction.GaloisIndex
import AnabelianGeometry.Foundations.LFunctions.ArtinInduction.AdditiveCharacterUniformizers
import AnabelianGeometry.Foundations.LFunctions.ArtinInduction.CharacterProduct
import AnabelianGeometry.Foundations.Curves.FunctionFieldPlaces.Main
import AnabelianGeometry.Foundations.Curves.WeilDifferentials.Main
import AnabelianGeometry.Foundations.ClassFieldTheory.HeckeCharacters.Conductor
import AnabelianGeometry.Foundations.ClassFieldTheory.LocalNorms.UnramifiedCharacter
import AnabelianGeometry.Foundations.ClassFieldTheory.FrobeniusElements.WellDefinedValue
import AnabelianGeometry.Foundations.LFunctions.MackeyFormula.InducedTraces
import AnabelianGeometry.Foundations.LFunctions.PlacesAbove.PlaceBelow
import AnabelianGeometry.Foundations.LFunctions.ArtinInduction.Hurwitz
import AnabelianGeometry.Foundations.LFunctions.GaussSums.ExtensionOfLocal
import AnabelianGeometry.Foundations.LFunctions.GaussSums.PlaceBelow
import AnabelianGeometry.Foundations.Curves.DegreeOneDivisor.Main

noncomputable section

namespace PadicSections
namespace G
namespace FunctionFieldLFunctionRoots

theorem artinInducedLFunctionRoots_of_leaves (hHKr : HeckeLFunctionRoots) (hId : BId) (hRD : GaloisCharacterReciprocity) (hFin : FunctionFieldDivisorFiniteness) (hSourceGaloisDataForLargePrimes : HeckeCharacterPullback)
    (hNC : ConductorOfNormPullback) (hCnt : SumResidueDegreesEqIndex) (hCst : ConstantFieldCardOfExtension) (hMack : MackeyFormulaAtFrobeniusPowers) (hGsLoc : LocalSumRatioRootOfUnity) :
    ArtinInducedLFunctionRoots := by
  have hInd : ArtinInductionPowerSumFormula := artinInductionPowerSumFormula_of base_holds hFin existsPlaceBelow_holds hMack
  exact artinInducedLFunctionRoots_of hHKr (artinReductionToFixedField_of3 (fixedFieldIsFunctionField₂_of fixingSubgroupIndexEqDegree_holds hCst) (artEnv_of (weilDifferentialExists_holds base_holds))
    bCond_holds (twistedNormPullbackAtConductor_of hSourceGaloisDataForLargePrimes (artin_unramifiedHeckeCharOfGaloisChar_of (artinReciprocityCharacters_of_reciprocity hId hRD)) hNC hCnt hFin) hInd
    (artin_unramifiedHurwitzFormula_of hFin hHKr hInd) (epsilonRatioRootOfUnityLocal_of every_place_liesOver_place hGsLoc) hCnt (existsDivisorDegreeOne_of base_holds))

end FunctionFieldLFunctionRoots
end G
end PadicSections
