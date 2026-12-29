import Motives.AbelianVarieties.Shtukas.Abelian.ReferenceVariety.SeparatedEigenvalues.Density
import Motives.AbelianVarieties.Weights.Main

theorem ShtukaTheory.Abelian.Reference.Separated.separatedTheorem (ℓ : ℕ) [Fact ℓ.Prime] : SeparatedTheorem ℓ :=
  of_satoTate (Weights.satoTateTheorem ℓ)
