import ArtinConjecture.GaloisFields.Statements.RamifiedPlaces.StepConductor
import ArtinConjecture.GaloisFields.HeckeAlgebras.SatakeData.WeakTransfers
import ArtinConjecture.GaloisFields.LFunctions.InductionAdjunction.Main
import ArtinConjecture.GaloisFields.AutomorphicForms.Twists.Main
import ArtinConjecture.GaloisFields.Adeles.HeckeCharacters.FormOfCharacter
import ArtinConjecture.GaloisFields.Assembly.CyclicBaseChange.PointSequence
import ArtinConjecture.GaloisFields.AutomorphicForms.SatakeParameters.StrongMultiplicityOne
import ArtinConjecture.GaloisFields.Assembly.BaseChange.FieldTowers
import ArtinConjecture.GaloisFields.GaloisRepresentations.MackeyFormula.Unramified
import ArtinConjecture.GaloisFields.AutomorphicForms.SatakeParameters.NearEquivalence
import ArtinConjecture.GaloisFields.Assembly.BaseChange.SolvableCase
import ArtinConjecture.GaloisFields.Assembly.BaseChange.DegreeOneTowers
import ArtinConjecture.GaloisFields.LFunctions.RankinSelberg.Orthogonality
import ArtinConjecture.GaloisFields.AutomorphicForms.LuoRudnickSarnak.Main
import ArtinConjecture.GaloisFields.AutomorphicForms.FiniteComponents.Main
import ArtinConjecture.GaloisFields.GaloisRepresentations.ParameterFamilies.Main
import ArtinConjecture.GaloisFields.Assembly.CyclicBaseChange.Prerequisites
set_option autoImplicit false

theorem ArtinGalois.StepConductorPieces.localParametersBaseCase_holds : ArtinGalois.StepConductorPieces.BaseChangeBaseCase := by
  unfold ArtinGalois.StepConductorPieces.BaseChangeBaseCase
  intro hM
  obtain ⟨hL, hL2, -⟩ := ArtinGalois.EJ.jLent_holds
  have hbf := ArtinGalois.ComparisonReductions.finitePlaceComparisonOfLocalGlobal_holds hL2 hL
  have hbe := ArtinGalois.ComparisonReductions.familyExistenceOfLocalGlobal_holds hL2
  have hnp := ArtinGalois.ComparisonReductions.nNearPar_holds hL2 hL hbf hbe
  have hor := (ArtinGalois.ComparisonReductions.nOrth_holds hL2 hL hbf hbe).1
  have hlrs := ArtinGalois.ComparisonReductions.luoRudnickSarnakOfLocalGlobal_holds hL2 hL hbf hbe
  have hadj := ArtinGalois.Pair.adj_holds
  have hplacePrimeCompat := ArtinGalois.Pair.weakTransferIffDataEq_holds
  have hsmo := ArtinGalois.EN.strongMultiplicityOneReduction_holds hor hlrs hadj
  exact ⟨hplacePrimeCompat, hadj, ArtinGalois.InducedDatumApproximation.tw_holds, ArtinGalois.LocalGlobalCompatibilityInputs.hkForm_holds, ArtinGalois.EN.innerProductOfAdjoint_holds hadj, hsmo,
    ArtinGalois.EN.nTowers_holds, ArtinGalois.EN.nMackey_holds, hnp, ArtinGalois.EN.solvable_baseChange_reduction hM hplacePrimeCompat hsmo hnp,
    ArtinGalois.EN.nTowOne_holds hM hplacePrimeCompat ArtinGalois.InducedDatumApproximation.tw_holds hnp⟩
