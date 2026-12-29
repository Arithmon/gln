import ArtinConjecture.SolubleLayers.Main.Hypotheses
import ArtinConjecture.SolubleLayers.Main.LayerFamilies.Weights
import ArtinConjecture.GaloisFields.Statements.Automorphy.QuadraticExtensionCase
import ArtinConjecture.GaloisFields.Statements.AutomorphyLifting.AuxiliaryPrimes
import ArtinConjecture.GaloisFields.Statements.MainTheorems.ExactReciprocity
import ArtinConjecture.GaloisFields.Statements.Families.CentralCharacter
import ArtinConjecture.GaloisFields.Statements.MainTheorems.SmoothInfinitesimalParameter
import ArtinConjecture.GaloisFields.Statements.Rigidity.ContinuousModels
set_option autoImplicit false

namespace ArtinGalois.J6

def PartnerArch : Prop := ArtinSoluble.Main.LayerFamilies.Arch

def PartnerBC : Prop := ∀ {k₀ : ∀ (p : ℕ) [Fact p.Prime], ℕ}, ArtinGalois.BNodes33.ImpLargeC (ArtinSoluble.Main.Cond.steep k₀) → ArtinGalois.BEnd.TheoremB0_3'

end ArtinGalois.J6
