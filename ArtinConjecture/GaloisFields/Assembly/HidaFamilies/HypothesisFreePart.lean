import ArtinConjecture.GaloisFields.Assembly.HidaFamilies.HypothesisFreeStatement
import ArtinConjecture.GaloisFields.Families.BasePointForm.Main
import ArtinConjecture.GaloisFields.Families.BasePointForm.OrdinaryPoint
import ArtinConjecture.GaloisFields.Families.BasePointForm.SatakeParameters
import ArtinConjecture.GaloisFields.AutomorphicForms.DihedralDescent.Main
import ArtinConjecture.GaloisFields.AutomorphicForms.DescendedForm.Main
import ArtinConjecture.GaloisFields.AutomorphicForms.DescentBaseChange.Main
import ArtinConjecture.GaloisFields.AutomorphicForms.QuadraticDescent.Main
import ArtinConjecture.GaloisFields.GaloisRepresentations.InducedDeterminant.Main
import ArtinConjecture.GaloisFields.AutomorphicForms.CyclicInduction.Main
import ArtinConjecture.GaloisFields.PadicHodgeTheory.CharacterWeights.Main
import ArtinConjecture.GaloisFields.AutomorphicForms.DescendedForm.GaloisInvariance
import ArtinConjecture.GaloisFields.AutomorphicForms.ParametersAboveP.Main
import ArtinConjecture.GaloisFields.AutomorphicForms.DescendedForm.Weight
import ArtinConjecture.GaloisFields.AutomorphicForms.CyclicInduction.CyclicExtension
import ArtinConjecture.GaloisFields.AutomorphicForms.CyclicInduction.HeckeCharacter
import ArtinConjecture.GaloisFields.AutomorphicForms.CyclicInduction.LocalConclusion
import ArtinConjecture.GaloisFields.GaloisRepresentations.LocalInduction.Main
import ArtinConjecture.GaloisFields.GaloisRepresentations.LocalInduction.WeilFrobenius
import ArtinConjecture.GaloisFields.LocalFields.WeilGroupEmbeddings.Main
import ArtinConjecture.GaloisFields.LocalFields.WeilGroupEmbeddings.GaloisImage
import ArtinConjecture.GaloisFields.LocalFields.WeilGroupEmbeddings.Density
import ArtinConjecture.GaloisFields.LocalFields.WeilGroupEmbeddings.InducedPlace
import ArtinConjecture.GaloisFields.ClassFieldTheory.AlgebraicHeckeCharacters.ValueAtP
import ArtinConjecture.GaloisFields.ClassFieldTheory.SmallPlaceValues.Weights
import ArtinConjecture.GaloisFields.PadicHodgeTheory.CharacterAboveP.Main
import ArtinConjecture.GaloisFields.AutomorphicForms.ParametersAboveP.Descent
import ArtinConjecture.GaloisFields.AutomorphicForms.ParametersAboveP.HeckeCharacter
import ArtinConjecture.GaloisFields.PadicHodgeTheory.CharacterAboveP.SmallUnits
import ArtinConjecture.GaloisFields.ClassFieldTheory.SmallPlaceValues.Main
import ArtinConjecture.GaloisFields.GaloisRepresentations.InducedDeterminant.SatakeParameter
import ArtinConjecture.GaloisFields.GaloisRepresentations.InducedDeterminant.Transfer
import ArtinConjecture.GaloisFields.AutomorphicForms.ParametersAboveP.ConjugatePlaces
import ArtinConjecture.GaloisFields.AutomorphicForms.ParametersAboveP.SplitQuadraticDescent
import ArtinConjecture.GaloisFields.AutomorphicForms.ParametersAboveP.Induction
import ArtinConjecture.GaloisFields.AutomorphicForms.ParametersAboveP.UniqueSmallPlace
import ArtinConjecture.GaloisFields.Families.AxisInduction.PlacesAboveP
import ArtinConjecture.GaloisFields.Families.AxisInduction.DiagonalCharacterSum
import ArtinConjecture.GaloisFields.Families.AxisWeight.SmallEmbeddings
import ArtinConjecture.GaloisFields.Families.AxisWeight.EtaSmallPlaces
import ArtinConjecture.GaloisFields.ClassFieldTheory.AxisArtinMap.Main
import ArtinConjecture.GaloisFields.GaloisRepresentations.OpenImage.Main
import ArtinConjecture.GaloisFields.ClassFieldTheory.UnitImage.Main
import ArtinConjecture.GaloisFields.ClassFieldTheory.AxisInjectivity.Main
import ArtinConjecture.GaloisFields.ClassFieldTheory.AxisArtinMap.LocalMain
import ArtinConjecture.GaloisFields.ClassFieldTheory.UnitImage.InertiaImage
import ArtinConjecture.GaloisFields.ClassFieldTheory.UnitImage.UnramifiedMain
import ArtinConjecture.GaloisFields.ClassFieldTheory.AxisInjectivity.GaloisCharacter
import ArtinConjecture.GaloisFields.ClassFieldTheory.AxisInjectivity.LocalLogarithm
import ArtinConjecture.GaloisFields.ClassFieldTheory.AxisArtinMap.EmbeddingRange
import ArtinConjecture.GaloisFields.ClassFieldTheory.AxisArtinMap.ArtinKernel
import ArtinConjecture.GaloisFields.ClassFieldTheory.CharacterFromUnits.CMField
import ArtinConjecture.GaloisFields.ClassFieldTheory.CharacterFromUnits.Main
import ArtinConjecture.GaloisFields.ClassFieldTheory.CharacterFromUnits.LocalUnitMapMain
import ArtinConjecture.GaloisFields.Families.CyclicExtension.BasePointBaseChange
import ArtinConjecture.GaloisFields.Families.SolubleDescent.FormDescent
import ArtinConjecture.GaloisFields.AutomorphicForms.CyclicBaseChange.Main
import ArtinConjecture.GaloisFields.AutomorphicForms.CuspFormSpan.SphericalCuspidal
import ArtinConjecture.GaloisFields.ClassFieldTheory.RankOneReciprocity.HeckeMain
import ArtinConjecture.GaloisFields.ClassFieldTheory.HeckeCharacters.NormAndCentralCharacter
import ArtinConjecture.GaloisFields.ClassFieldTheory.HeckeCharacters.FiniteOrder
import ArtinConjecture.GaloisFields.AutomorphicForms.ToralForms.FixedVectors
import ArtinConjecture.GaloisFields.AutomorphicForms.CyclicBaseChange.LocalCompatibility
import ArtinConjecture.GaloisFields.AutomorphicForms.StrongMultiplicityOne.Main
import ArtinConjecture.GaloisFields.AutomorphicForms.ToralForms.Main
import ArtinConjecture.GaloisFields.AutomorphicForms.TwistConjugateDual.Main
import ArtinConjecture.GaloisFields.ClassFieldTheory.RankOneReciprocity.UnramifiedAlmostEverywhere
import ArtinConjecture.GaloisFields.AutomorphicForms.CuspFormSpan.SphericalVector
import ArtinConjecture.GaloisFields.Families.EisensteinPoints.NonAbelianNotEisenstein
import ArtinConjecture.GaloisFields.Families.EisensteinPoints.ClusterPoint
import ArtinConjecture.GaloisFields.GaloisRepresentations.DihedralInduction.NonAbelian
import ArtinConjecture.GaloisFields.GaloisRepresentations.DihedralInduction.DiagonalElement
import ArtinConjecture.GaloisFields.Families.EisensteinPoints.NullSequence
import ArtinConjecture.GaloisFields.Families.EisensteinPoints.EisensteinPolynomial
import ArtinConjecture.GaloisFields.LocalFields.CoefficientRings.Main
import ArtinConjecture.GaloisFields.Families.IwasawaAlgebra.Main
import ArtinConjecture.GaloisFields.HeckeAlgebras.BaseChangeMap.Main
import ArtinConjecture.GaloisFields.Families.AuxiliaryFamilies.Density
import ArtinConjecture.GaloisFields.Families.FormBaseChange.Main
import ArtinConjecture.GaloisFields.AutomorphicForms.CyclicTowerBaseChange.Main
import ArtinConjecture.GaloisFields.Families.EisensteinPoints.EisensteinVanishing
import ArtinConjecture.GaloisFields.Families.EisensteinPoints.LimitAndFiniteness
import ArtinConjecture.GaloisFields.Families.FormBaseChange.PullbackCharacterBlocks
import ArtinConjecture.GaloisFields.Families.FormBaseChange.Level
import ArtinConjecture.GaloisFields.Families.FormBaseChange.Ordinarity
import ArtinConjecture.GaloisFields.Families.FormBaseChange.EmbeddingCount
import ArtinConjecture.GaloisFields.ClassFieldTheory.ArtinReciprocityRankOne.HeckeCharacterTriviality
import ArtinConjecture.GaloisFields.ClassFieldTheory.ArtinReciprocityRankOne.FormToCharacter
import ArtinConjecture.GaloisFields.ClassFieldTheory.ArtinReciprocityRankOne.CharacterToForm
import ArtinConjecture.GaloisFields.ClassFieldTheory.ArtinReciprocityRankOne.WeilDeligne
set_option autoImplicit false
namespace ArtinGalois.Fam.FAsmB
open ArtinGalois.Fam

theorem automorphicInputsOfKnown_holds : AutomorphicInputsOfKnown := by
  intro _ hL hLLC h1b h3a h3b hA2i hPar
  have h1 : ArtinGalois.Fam.InTw := ArtinGalois.Fam.n_InTw_holds hLLC ArtinGalois.Fam.nonzeroMembersCuspidalSameSpace_holds
  have h2 : ArtinGalois.Fam.LocalParameterExistsUnique := (ArtinGalois.Fam.localParametersOfSameSpace_holds ArtinGalois.Fam.nonzeroMembersCuspidalSameSpace_holds).1
  have h3 : ArtinGalois.Fam.SatakeIffUnramifiedParameter := (ArtinGalois.Fam.localParametersOfSameSpace_holds ArtinGalois.Fam.nonzeroMembersCuspidalSameSpace_holds).2
  have h4 : ArtinGalois.Fam.ExistsSphericalCuspVector := ArtinGalois.Fam.sphericalVectorOfLocalParameters_holds₂ ArtinGalois.Fam.nonzeroMembersCuspidalSameSpace_holds h2 h3
  have h5 : ArtinGalois.Fam.StrongMultiplicityOneHypothesis := ArtinGalois.Fam.strong_multiplicity_one_holds h2 h3 hL.uniqueComplexParameter h4
  have h6 : ArtinGalois.Fam.CyclicBaseChangeHypothesis := (ArtinGalois.Fam.cyclic_baseChange_holds h1 h5 h1b).1
  have h7 : ArtinGalois.Fam.BaseChangeIsobaricSum := (ArtinGalois.Fam.cyclic_baseChange_holds h1 h5 h1b).2
  have h8 : ArtinGalois.Fam.BaseChangeExactUnramified := ArtinGalois.Fam.baseChangeUnramifiedOfMultOne_holds ArtinGalois.Fam.nonzeroMembersCuspidalSameSpace_holds h5 h1b
  have h9 : ArtinGalois.Fam.BaseChangeExactAtInfinity := hL.baseChangeInfinity ArtinGalois.Fam.nonzeroMembersCuspidalSameSpace_holds h5 h1b
  have h10 : ArtinGalois.Fam.BaseChangeLocallyExact := ArtinGalois.Fam.baseChangeLocalOfFiniteInfinite_holds h8 h9
  have h11 : ArtinGalois.Fam.HeckeCharOfDeRhamCharacter := ArtinGalois.Fam.heckeCharOfUnramifiedAlmostEverywhere_holds ArtinGalois.Fam.inUnr_holds
  have h12 : ArtinGalois.Fam.NormCompositionOfLocalLanglands := ArtinGalois.Fam.F8B_hk2.n_j2_holds ArtinGalois.Fam.F8B_hk2.heckeCharTrivialOfAlmostAll_holds hL.cenParC hL.parC1 hL.normA
  have h13 : ArtinGalois.Fam.HeckeCharNormCompositionExact := h12 hLLC
  have h14 : ArtinGalois.Fam.F8B_hk3.ArtinReciprocityForward := ArtinGalois.Fam.F8B_hk3.n_Fwd_holds ArtinGalois.Fam.F8B_hk2.heckeCharTrivialOfAlmostAll_holds hL.cenParC hL.parC1
  have h15 : ArtinGalois.Fam.F8B_hk3.ArtinReciprocityBackward := ArtinGalois.Fam.F8B_hk3.n_Bwd_holds ArtinGalois.Fam.F8B_hk2.heckeCharTrivialOfAlmostAll_holds hL.cenParC hL.parC1
  have h16 : ArtinGalois.Fam.ArtinReciprocityOfLocalLanglands := ArtinGalois.Fam.F8B_hk3.n_join_holds h14 h15 ArtinGalois.Fam.F8B_hk3.wDl_holds ArtinGalois.Fam.F8B_hk3.wDp_holds
  have h17 : ArtinGalois.Fam.ArtinReciprocityTotallyComplex := h16 hLLC
  have h18 : ArtinGalois.Fam.CentralCharacterOfLocalLanglands := ArtinGalois.Fam.F8B_hk2.n_j4_holds ArtinGalois.Fam.F8B_hk2.heckeCharTrivialOfAlmostAll_holds hL.cenParC hL.parC1
  have h19 : ArtinGalois.Fam.CentralCharacterRankOneForm := h18 hLLC ArtinGalois.Fam.nonzeroMembersCuspidalSameSpace_holds
  have h20 : ArtinGalois.Fam.InRat := hL.nInRat hA2i hPar h1b h5
  have h21 : ArtinGalois.Fam.F8B_lev.LocalComponentIsotypic := hL.isotypicOfSameSpace₂ ArtinGalois.Fam.nonzeroMembersCuspidalSameSpace_holds
  have h22 : ArtinGalois.Fam.N_InLev := ArtinGalois.Fam.F8B_lev.n_join_holds hL.levDn hL.levUp h21
  have h23 : ArtinGalois.Fam.InLev := h22 hLLC h5
  have h24 : ArtinGalois.Fam.InTor := ArtinGalois.Fam.n_InTor_holds hLLC
  exact ⟨h6, h7, h10, h1, h5, ⟨h11, h13, h17, h19⟩, h20, h23, h24, h1b, h3a, h3b, hLLC⟩

theorem axisWeightMapOfAutomorphicInputs_holds : AxisWeightMapOfAutomorphicInputs := by
  intro _ hI
  have h1 : ArtinGalois.Fam.AxisClassFieldTheory.LocWd := ArtinGalois.Fam.LocalArtinImage.n_LocWd_holds ArtinGalois.Fam.LocalArtinImage.galTrans_holds ArtinGalois.Fam.LocalArtinImage.embSame_holds ArtinGalois.Fam.LocalArtinImage.powNbhd_holds ArtinGalois.Fam.LocalArtinImage.localArtinKernel_holds
  have h2 : ArtinGalois.Fam.AxisClassFieldTheory.LocTot := ArtinGalois.Fam.LocalArtinImage.n_LocTot_holds ArtinGalois.Fam.LocalArtinImage.galTrans_holds ArtinGalois.Fam.LocalArtinImage.embSame_holds ArtinGalois.Fam.LocalArtinImage.powNbhd_holds ArtinGalois.Fam.LocalArtinImage.localArtinKernel_holds
  have h3 : ArtinGalois.Fam.LocalUnitInjectivity.GalChar := ArtinGalois.Fam.GaloisReciprocityTransfer.n_join_holds ArtinGalois.Fam.GaloisReciprocityTransfer.compositumCMStructure_holds ArtinGalois.Fam.GaloisReciprocityTransfer.galOfLoc_holds ArtinGalois.Fam.GaloisReciprocityTransfer.artinMapEqReciprocityAlongEmbedding_holds ArtinGalois.Fam.GaloisReciprocityTransfer.locNu_holds
  have h4 : ArtinGalois.Fam.InertiaFiniteIndex.InjectiveModTorsionOfArtinReciprocity := ArtinGalois.Fam.LocalUnitInjectivity.n_join_holds ArtinGalois.Fam.LocalUnitInjectivity.locLog_holds h3
  have h5 : ArtinGalois.Fam.AxisClassFieldTheory.UnitImageInjectiveModTorsion := h4 hI.llc hI.hecke.2.2.1 hI.smo h1
  have h6 : ArtinGalois.Fam.InertiaFiniteIndex.NoUnramifiedZpCharacter := ArtinGalois.Fam.InertiaFiniteIndex.noUnramifiedZpReduction_holds hI.llc hI.hecke.2.2.1 hI.smo
  have h7 : ArtinGalois.Fam.InertiaFiniteIndex.ClosedS := ArtinGalois.Fam.InertiaFiniteIndex.n_ClosedS_holds h1 h2
  have h8 : ArtinGalois.Fam.AxisClassFieldTheory.FiniteIndexOfLocalLanglands := ArtinGalois.Fam.InertiaFiniteIndex.n_join_holds h6 ArtinGalois.Fam.InertiaFiniteIndex.inertiaImageSmallPlace_holds h7
  have h9 : ArtinGalois.Fam.AxisClassFieldTheory.UnitImageFiniteIndex := h8 hI.llc
  have h10 : ArtinGalois.Fam.AxisWeightMapImplication := ArtinGalois.Fam.AxisClassFieldTheory.n_join_holds h1 h2 h5 h9
  have h11 : ArtinGalois.Fam.WeightRingProperties := ArtinGalois.Fam.weightRingImplication_holds ArtinGalois.Fam.coefficientRingProperties_holds
  have h12 : ArtinGalois.Fam.AxisWeightMapUnique := h10 hI.llc h11
  exact h12

theorem basicConclusionOfAutomorphicInputs_holds : BasicConclusionOfAutomorphicInputs := by
  intro _ hC hI
  have h1 : ArtinGalois.Fam.WeightRingProperties := ArtinGalois.Fam.weightRingImplication_holds ArtinGalois.Fam.coefficientRingProperties_holds
  have h2 : ArtinGalois.Fam.FinOrderCharsZariskiDense := ArtinGalois.Fam.densityImplication_holds ArtinGalois.Fam.coefficientRingProperties_holds
  have h3 : ArtinGalois.Fam.HeckeBaseChangeHom := ArtinGalois.Fam.heckeBaseChangeTheorems_holds ArtinGalois.Fam.coefficientRingProperties_holds h1
  have h4 : ArtinGalois.Fam.BaseChangeTowerProperties := ArtinGalois.Fam.towerImplication_holds hI
  have h5 : ArtinGalois.Fam.F8T_form.BaseChangeOrdinary := ArtinGalois.Fam.F8f_ord.n_join_holds ArtinGalois.Fam.F8f_ord.embCount_holds
  have h6 : ArtinGalois.Fam.FormImplication := ArtinGalois.Fam.F8T_form.n_join_holds h5 ArtinGalois.Fam.F8T_form.pBlk_holds ArtinGalois.Fam.F8T_form.pLev_holds ArtinGalois.Fam.F8T_form.pInv_holds
  have h7 : ArtinGalois.Fam.ToralBaseChangeIsForm := h6 hI h1 h4
  have h8 : ArtinGalois.Fam.L7s := (ArtinGalois.Fam.not_eisenstein_of_nonAbelian_occurring ArtinGalois.Fam.coefficientRingProperties_holds h1 ArtinGalois.Fam.null_ex_holds).1
  have h9 : ArtinGalois.Fam.L7a := (ArtinGalois.Fam.not_eisenstein_of_nonAbelian_occurring ArtinGalois.Fam.coefficientRingProperties_holds h1 ArtinGalois.Fam.null_ex_holds).2
  have h10 : ArtinGalois.Fam.EisensteinLocusThirdImplication := ArtinGalois.Fam.F8E_7c.n_join_holds ArtinGalois.Fam.F8E_7c.universalLevelPointsIntegralAndLimits_holds ArtinGalois.Fam.F8E_7c.universalHomotopyOperatorsFinite_holds ArtinGalois.Fam.F8E_7c.universalEisensteinPointVanishing_holds
  have h11 : ArtinGalois.Fam.L7c := h10 ArtinGalois.Fam.coefficientRingProperties_holds h1 hI.smo ArtinGalois.Fam.existsEisensteinPolynomial_holds ArtinGalois.Fam.null_ex_holds
  have h12 : ArtinGalois.Fam.L8a := ArtinGalois.Fam.dihedralInduction_nonAbelian hI.hecke hI.smo ArtinGalois.Fam.null_ex_holds
  have h13 : ArtinGalois.Fam.AxisClassFieldTheory.LocWd := ArtinGalois.Fam.LocalArtinImage.n_LocWd_holds ArtinGalois.Fam.LocalArtinImage.galTrans_holds ArtinGalois.Fam.LocalArtinImage.embSame_holds ArtinGalois.Fam.LocalArtinImage.powNbhd_holds ArtinGalois.Fam.LocalArtinImage.localArtinKernel_holds
  have h14 : ArtinGalois.Fam.AxisClassFieldTheory.LocTot := ArtinGalois.Fam.LocalArtinImage.n_LocTot_holds ArtinGalois.Fam.LocalArtinImage.galTrans_holds ArtinGalois.Fam.LocalArtinImage.embSame_holds ArtinGalois.Fam.LocalArtinImage.powNbhd_holds ArtinGalois.Fam.LocalArtinImage.localArtinKernel_holds
  have h15 : ArtinGalois.Fam.LocalUnitInjectivity.GalChar := ArtinGalois.Fam.GaloisReciprocityTransfer.n_join_holds ArtinGalois.Fam.GaloisReciprocityTransfer.compositumCMStructure_holds ArtinGalois.Fam.GaloisReciprocityTransfer.galOfLoc_holds ArtinGalois.Fam.GaloisReciprocityTransfer.artinMapEqReciprocityAlongEmbedding_holds ArtinGalois.Fam.GaloisReciprocityTransfer.locNu_holds
  have h16 : ArtinGalois.Fam.InertiaFiniteIndex.InjectiveModTorsionOfArtinReciprocity := ArtinGalois.Fam.LocalUnitInjectivity.n_join_holds ArtinGalois.Fam.LocalUnitInjectivity.locLog_holds h15
  have h17 : ArtinGalois.Fam.AxisClassFieldTheory.UnitImageInjectiveModTorsion := h16 hI.llc hI.hecke.2.2.1 hI.smo h13
  have h18 : ArtinGalois.Fam.InertiaFiniteIndex.NoUnramifiedZpCharacter := ArtinGalois.Fam.InertiaFiniteIndex.noUnramifiedZpReduction_holds hI.llc hI.hecke.2.2.1 hI.smo
  have h19 : ArtinGalois.Fam.InertiaFiniteIndex.ClosedS := ArtinGalois.Fam.InertiaFiniteIndex.n_ClosedS_holds h13 h14
  have h20 : ArtinGalois.Fam.AxisClassFieldTheory.FiniteIndexOfLocalLanglands := ArtinGalois.Fam.InertiaFiniteIndex.n_join_holds h18 ArtinGalois.Fam.InertiaFiniteIndex.inertiaImageSmallPlace_holds h19
  have h21 : ArtinGalois.Fam.AxisClassFieldTheory.UnitImageFiniteIndex := h20 hI.llc
  have h22 : ArtinGalois.Fam.AxisWeightMapImplication := ArtinGalois.Fam.AxisClassFieldTheory.n_join_holds h13 h14 h17 h21
  have h23 : ArtinGalois.Fam.AxisWeightMapUnique := h22 hI.llc h1
  have h24 : ArtinGalois.Fam.AxisGaloisImageOpen := ArtinGalois.Fam.openImage_totallyReal_composite_holds ArtinGalois.Fam.coefficientRingProperties_holds h23
  have h25 : ArtinGalois.Fam.L8b := ArtinGalois.Fam.n_L8b_holds ArtinGalois.Fam.coefficientRingProperties_holds h1 ArtinGalois.Fam.existsEisensteinPolynomial_holds ArtinGalois.Fam.null_ex_holds h23 h24
  have h26 : ArtinGalois.Fam.LocalInductionOfCharacter.LocalEmbeddingAtPlaceAbove := ArtinGalois.Fam.EmbeddingPlaces.n_join_holds ArtinGalois.Fam.EmbeddingPlaces.embPlace_holds ArtinGalois.Fam.EmbeddingPlaces.wDense_holds
  have h27 : ArtinGalois.Fam.InductionLocalCompatibility.LocInd := ArtinGalois.Fam.LocalInductionOfCharacter.n_join_holds ArtinGalois.Fam.LocalInductionOfCharacter.wGal_holds h26 ArtinGalois.Fam.LocalInductionOfCharacter.lDeg_holds
  have h28 : ArtinGalois.Fam.CuspidalInduction.InducedFormUnramifiedAwayFromP := ArtinGalois.Fam.InductionLocalCompatibility.n_join_holds ArtinGalois.Fam.CuspidalInduction.pFld_holds ArtinGalois.Fam.InductionLocalCompatibility.wkInd_holds ArtinGalois.Fam.InductionLocalCompatibility.unrSplit_holds h27 ArtinGalois.Fam.InductionLocalCompatibility.frobInv_holds
  have h29 : ArtinGalois.Fam.DescentsExistUnique.N_ind := ArtinGalois.Fam.CuspidalInduction.n_join_holds ArtinGalois.Fam.CuspidalInduction.pFld_holds ArtinGalois.Fam.CuspidalInduction.pHk_holds ArtinGalois.Fam.CuspidalInduction.notInvariantOfWeights_holds h28
  have h30 : ArtinGalois.Fam.DescentsExistUnique.N_wt := ArtinGalois.Fam.CharacterHodgeTateWeights.n_join_holds ArtinGalois.Fam.CharacterHodgeTateWeights.etaSmall_holds ArtinGalois.Fam.CharacterHodgeTateWeights.complexConjInvertsXi_holds ArtinGalois.Fam.CharacterHodgeTateWeights.rotationMovesCorrectedWeights_holds
  have h31 : ArtinGalois.Fam.DescentsExistUnique.WtPsi := h30 hI h23
  have h32 : ArtinGalois.Fam.DescentsExistUnique.CyclicInductionCuspFormExists := h29 hI h4 h31
  have h33 : ArtinGalois.Fam.DescentsExistUnique.N_det := ArtinGalois.Fam.InducedDetHeckeCharacter.n_join_holds ArtinGalois.Fam.InducedDetHeckeCharacter.pTr_holds ArtinGalois.Fam.InducedDetHeckeCharacter.pLoc_holds
  have h34 : ArtinGalois.Fam.DescentsExistUnique.InducedDeterminantIsHeckeCharacter := h33 hI h31
  have h35 : ArtinGalois.Fam.DescentsExistUnique.QuadraticDescentExists := ArtinGalois.Fam.DescentsExistUnique.quadraticDescentReduction_holds hI h4 h32 h34
  have h37 : ArtinGalois.Fam.DescentsExistUnique := ArtinGalois.Fam.DescentsExistUnique.n_join_holds hI h4 h23 h35 (fun x36_0 => (ArtinGalois.Fam.DescentsExistUnique.descentBaseChangeReduction_holds hI h4 h35 x36_0))
  have h38 : ArtinGalois.Fam.DescentLocalUnramified.IndAtP := ArtinGalois.Fam.InductionAtP.n_join_holds ArtinGalois.Fam.InductionAtP.placesOfCompositumAboveP_holds ArtinGalois.Fam.InductionAtP.wd_holds
  have h39 : ArtinGalois.Fam.DescentLocalUnramified.DescP2 := ArtinGalois.Fam.DescentLocalUnramified.n_DescP2_holds h38 ArtinGalois.Fam.DescentLocalUnramified.descAtP_holds ArtinGalois.Fam.DescentLocalUnramified.conjPar_holds ArtinGalois.Fam.DescentLocalUnramified.smallPlacesAboveP_holds
  have h40 : ArtinGalois.Fam.HeckeValueAtP.HeckeCharacterValueAtP := ArtinGalois.Fam.HeckeValueAtP.heckeValueAtPReduction_holds ArtinGalois.Fam.F8B_hk2.heckeCharTrivialOfAlmostAll_holds hC
  have h41 : ArtinGalois.Fam.CharacterUnramifiedAtP.SmallVal := ArtinGalois.Fam.HeckeValueAtP.n_join_holds ArtinGalois.Fam.HeckeValueAtP.compositumHeckeCharacterWeights_holds h40 ArtinGalois.Fam.HeckeValueAtP.sumSmall_holds
  have h42 : ArtinGalois.Fam.DescentLocalUnramified.CharP2 := ArtinGalois.Fam.CharacterUnramifiedAtP.n_join_holds ArtinGalois.Fam.CharacterUnramifiedAtP.charUnr_holds ArtinGalois.Fam.CharacterUnramifiedAtP.smallUnits_holds h41
  have h43 : ArtinGalois.Fam.DescentsToralLevelZero.DescentLocalPropertiesOfWeights := ArtinGalois.Fam.DescentLocalUnramified.parametersAbovePDescentReduction_holds ArtinGalois.Fam.CuspidalInduction.pFld_holds ArtinGalois.Fam.CuspidalInduction.pHk_holds ArtinGalois.Fam.CuspidalInduction.notInvariantOfWeights_holds h28 ArtinGalois.Fam.DescentLocalUnramified.hkL_holds h39 h42 ArtinGalois.Fam.DescentLocalUnramified.weilDeligneUnramifiedSum_holds
  have h44 : ArtinGalois.Fam.DescentsToralLevelZero.DescentLocalProperties := h43 h31
  have h45 : ArtinGalois.Fam.DescentsToralLevelZero.DescentWeightOfCharacterWeights := ArtinGalois.Fam.DescentsToralLevelZero.descentWeightReduction_holds ArtinGalois.Fam.CuspidalInduction.pFld_holds ArtinGalois.Fam.CuspidalInduction.pHk_holds ArtinGalois.Fam.CuspidalInduction.notInvariantOfWeights_holds h28
  have h46 : ArtinGalois.Fam.DescentsToralLevelZero.PWt := h45 h31
  have h47 : ArtinGalois.Fam.FamilyFormImplication := ArtinGalois.Fam.DescentsToralLevelZero.n_join_holds ArtinGalois.Fam.DescentsToralLevelZero.datumHasNeatLevel_holds h44 h46 ArtinGalois.Fam.DescentsToralLevelZero.pInv_holds
  have h48 : ArtinGalois.Fam.DescentsToralLevelZero := h47 hI h4 h23 h37
  have h49 : ArtinGalois.Fam.AnchorImplication := ArtinGalois.Fam.TwistedFormsAreAnchors.n_join_holds ArtinGalois.Fam.TwistedFormsAreAnchors.satAll_holds ArtinGalois.Fam.TwistedFormsAreAnchors.blocksAtLimitPrimes_holds ArtinGalois.Fam.TwistedFormsAreAnchors.coefficientsContainHeckeEigenvalues_holds
  have h50 : ArtinGalois.Fam.TwistedFormsAreAnchors := h49 hI h1 h23 h12 h37 h48
  have h51 : ArtinGalois.Fam.DescendedOldformExists := ArtinGalois.Fam.descendedOldformExists_holds hI h1 h4 h23 h37 h48 h50
  have h52 : ArtinGalois.Fam.SeedIsBaseChange := ArtinGalois.Fam.seedIsBaseChange_holds hI h4 h23 h50 h12
  exact { coefficientRingProperties₂ := ArtinGalois.Fam.coefficientRingProperties_holds, weightRingProperties₂ := h1, dense := h2, heckeBaseChangeHom₂ := h3, tower := h4, form := h7, l7s := h8, l7a := h9, l7b := ArtinGalois.Fam.l7b_holds, l7c := h11, l8a := h12, l8b := h25, f10_0 := h23, f10_2 := h24, desc := h37, dform := h48, wt := h31, anc := h50, f13_0 := h51, seed := h52 }

end ArtinGalois.Fam.FAsmB
