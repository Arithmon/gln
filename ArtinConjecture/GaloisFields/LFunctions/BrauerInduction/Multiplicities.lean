import ArtinConjecture.GaloisFields.Statements.BrauerInduction.LocalComponentExtension
import ArtinConjecture.GaloisFields.LFunctions.BrauerInduction.MultiplicityCore
set_option autoImplicit false

theorem ArtinGalois.CharacterMultiplicity.brauerCoreMultiplicityOfInputs_holds : ArtinGalois.CharacterMultiplicity.BrauerCoreMultiplicityOfInputs := by
  unfold ArtinGalois.CharacterMultiplicity.BrauerCoreMultiplicityOfInputs
  intro _ hM hO hFG hE hFS hBD hIT _ hXi
  exact ArtinGaloisProofs.brauerCoreM.core hM hO hFG hE hFS hBD hIT hXi
