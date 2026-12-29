import ArtinConjecture.GaloisFields.Statements.ConditionalStatements.ArtinOperations
import ArtinConjecture.GaloisFields.GaloisRepresentations.ArtinOperations.FromInduction
import ArtinConjecture.GaloisFields.GaloisRepresentations.RanksAndTraces.Main
set_option autoImplicit false

theorem ArtinGalois.EN.artinOperationsReduction_of_artInd (hI : ArtinGalois.ArtinFamilyInduction.ArtinInductionCompatibility) : ArtinGalois.EN.ArtinOperationsReduction := by
  unfold ArtinGalois.EN.ArtinOperationsReduction
  intro hM _ _
  exact ArtinGaloisProofs.ArtinFamilyOperations.artinFamiliesStable_of hM.llc.2.1 (ArtinGalois.FamilyRanksAndTraces.nRanks_holds hM.llc) hI

theorem ArtinGalois.ConditionalReductions.artinOperationsReduction_holds : ArtinGalois.ConditionalReductions.ArtinOperationsReduction := ArtinGalois.EN.artinOperationsReduction_of_artInd
