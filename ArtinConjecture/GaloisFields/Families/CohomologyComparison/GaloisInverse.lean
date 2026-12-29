import ArtinConjecture.GaloisFields.Statements.CohomologyComparison.AdelicGaloisExtension
import ArtinConjecture.GaloisFields.Families.InvariantForms.GaloisAction
set_option autoImplicit false
noncomputable section

theorem ArtinGalois.Fam.galKInv_holds : ArtinGalois.Fam.GalKInv := by
  unfold ArtinGalois.Fam.GalKInv
  intro B D γ h
  exact ArtinGaloisProofs.f7_71.galK_inv h
