import ArtinConjecture.GaloisFields.Statements.FamilyModel.Model
import ArtinConjecture.GaloisFields.AutomorphicForms.Towers.FieldLemmas
import ArtinConjecture.GaloisFields.PadicHodgeTheory.Breaks.CharacterSum
import ArtinConjecture.GaloisFields.NumberFields.AuxiliaryData.BaseFieldProperties
import ArtinConjecture.GaloisFields.NumberFields.AuxiliaryData.QuadraticFieldsProperties
import ArtinConjecture.GaloisFields.NumberFields.DihedralField.Properties
import ArtinConjecture.GaloisFields.NumberFields.AuxiliaryData.ResidueExtensionProperties
import ArtinConjecture.GaloisFields.NumberFields.LargeField.Properties
import ArtinConjecture.GaloisFields.GaloisRepresentations.BasePoint.Main
import ArtinConjecture.GaloisFields.GaloisRepresentations.Preliminaries.InvariantHomomorphism
import ArtinConjecture.GaloisFields.GaloisRepresentations.AuxiliaryPrimes.Main
import ArtinConjecture.GaloisFields.GaloisRepresentations.Reflections.Main
import ArtinConjecture.GaloisFields.GaloisRepresentations.InducedRepresentation.Main02
import ArtinConjecture.GaloisFields.GaloisRepresentations.Reflections.EigenvalueOne
import ArtinConjecture.GaloisFields.GaloisRepresentations.DistinctConjugates.BasePointCharacters
import ArtinConjecture.GaloisFields.GaloisRepresentations.DistinctConjugates.FamilyCharacters
import ArtinConjecture.GaloisFields.GaloisRepresentations.DistinctConjugates.InertiaImage
import ArtinConjecture.GaloisFields.NumberFields.LargeField.RestrictionSurjective
import ArtinConjecture.GaloisFields.ClassFieldTheory.Anticyclotomic.ConjugateDifference
import ArtinConjecture.GaloisFields.ClassFieldTheory.Anticyclotomic.RankOne
import ArtinConjecture.GaloisFields.ClassFieldTheory.PadicHomomorphisms.IndexTwoExtension
import ArtinConjecture.GaloisFields.ClassFieldTheory.QuadraticRankTwo.Main
import ArtinConjecture.GaloisFields.ClassFieldTheory.PadicHomomorphisms.InvariantHomomorphism
import ArtinConjecture.GaloisFields.ClassFieldTheory.PadicHomomorphisms.RationalRankOne
import ArtinConjecture.GaloisFields.ClassFieldTheory.PadicHomomorphisms.IndependentPair
import ArtinConjecture.GaloisFields.ClassFieldTheory.PadicHomomorphism.UnitRank
import ArtinConjecture.GaloisFields.ClassFieldTheory.PadicHomomorphism.Existence
import ArtinConjecture.GaloisFields.ClassFieldTheory.PadicHomomorphism.Main
set_option autoImplicit false

theorem ArtinGalois.J3.partnerB2_holds : ArtinGalois.J3.PartnerB2 := by
  unfold ArtinGalois.J3.PartnerB2
  intro B Δ
  have hcd0 := ArtinGalois.BNodes18.conjDistinctR0_holds
  have hcdw := ArtinGalois.BNodes23.conjugatesDistinctOfInertia_holds ArtinGalois.BNodes23.inertiaG_holds
  have hAC : ArtinGalois.BNodes16.AntiCyc := ArtinGalois.BNodes21.anticyclotomicOfNonInvariant_holds
    (ArtinGalois.BNodes21.nonInvariantOfIndependent_holds ArtinGalois.BNodes21.cycOne_holds ArtinGalois.BNodes21.indep2_holds)
  have hAR : ArtinGalois.BNodes18.AntiCycRank1 := ArtinGalois.BNodes21.anticyclotomicRankOneOfRankTwo_holds ArtinGalois.BNodes21.quadraticRankTwo_holds ArtinGalois.BNodes21.cycPlus_holds
  have hLam : ArtinGalois.BNodes.Lam := ArtinGalois.AutomorphyLiftingGlobalData.l_lam_holds (ArtinGalois.AutomorphyLiftingGlobalData.l_abs_holds ArtinGalois.AutomorphyLiftingGlobalData.lamUnit_holds)
  exact
    { c1 := ArtinGalois.BNodes2.totallyComplexNotCMClaims_holds Δ.d1
      c2 := ArtinGalois.BNodes2.splitUnramifiedFieldClaims_holds Δ.d1 Δ.d2
      c6 := ArtinGalois.BNodes2.dihedralStepTotallyRealClaims_holds B.p Δ.d1 Δ.d2 Δ.d3 Δ.d4 Δ.d5 Δ.d6
      c7 := ArtinGalois.BNodes2.twoStepTowerUnramifiedClaims_holds B.p Δ.d1 Δ.d2 Δ.d3 Δ.d4 Δ.d5 Δ.d6 Δ.d7
      c8 := ArtinGalois.BNodes.seed_holds ArtinGalois.Data.b1_1_holds B.p Δ.d1 Δ.d2 Δ.d3 Δ.d4 Δ.d5 Δ.d6 Δ.d7 Δ.d8
      c9 := (ArtinGalois.BNodes2.largeFieldClaims_holds (fun p _ T T' Fs hT => ArtinGaloisProofs.tower.tower_field_exists p T T' Fs hT)
        B.p Δ.d1 Δ.d2 Δ.d3 Δ.d4 Δ.d5 Δ.d6 Δ.d7 Δ.d8).2 Δ.d9
      c11 := ArtinGalois.AutomorphyLiftingGlobalData.limitPrimeGoodness_holds B.p Δ.d1 Δ.d2 Δ.d3 Δ.d4 Δ.d5 Δ.d6 Δ.d7 Δ.d8 Δ.d9 Δ.d10 Δ.d11
      b2_3 := ArtinGalois.BNodes2.globalDataAuxiliaryProperty_holds B.p Δ.d1 Δ.d2 Δ.d3 Δ.d4 Δ.d5 Δ.d6 Δ.d7 Δ.d8 Δ.d9 Δ.d10
      b2_4 := ArtinGalois.BNodes28.largeImageOddComplexConjugation_holds hLam (ArtinGalois.BNodes19.irreducibleOfConjugatesDistinct_holds hcd0 hcdw)
        (ArtinGalois.BNodes28.oddComplexConjEigenvalueOfDistinct_holds hcd0 hcdw ArtinGalois.BNodes2.globalDataAuxiliaryProperty_holds ArtinGalois.BNodes6.i9Onto_holds)
        ArtinGalois.BNodes2.globalDataAuxiliaryProperty_holds hAC hAR ArtinGalois.BNodes6.i9Onto_holds
        B.p Δ.d1 Δ.d2 Δ.d3 Δ.d4 Δ.d5 Δ.d6 Δ.d7 Δ.d8 Δ.d9 Δ.d10 }
