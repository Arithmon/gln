import ArtinConjecture.SolubleLayers.LinearMethod.GaloisRepresentations.Assembly.Bundles
import ArtinConjecture.SolubleLayers.LinearMethod.GaloisRepresentations.GaloisForms.Family
import ArtinConjecture.SolubleLayers.LinearMethod.GaloisRepresentations.PluckerCone
import ArtinConjecture.SolubleLayers.LinearMethod.FamilySlices.Main
import ArtinConjecture.SolubleLayers.LinearMethod.FamilySlices.SliceRepresentation
import ArtinConjecture.SolubleLayers.LinearMethod.FamilySlices.HeckeLaws
import ArtinConjecture.SolubleLayers.LinearMethod.FixedPrimes.Reflection
import ArtinConjecture.SolubleLayers.LinearMethod.Families.Values.Main
import ArtinConjecture.SolubleLayers.LinearMethod.RepresentationExistence
import ArtinConjecture.SolubleLayers.LinearMethod.GaloisRepresentations.Systems.Specialisation
import ArtinConjecture.SolubleLayers.LinearMethod.Families.Galois.SelmerDeterminants
import ArtinConjecture.SolubleLayers.LinearMethod.Families.Values.Standard
import ArtinConjecture.SolubleLayers.LinearMethod.Families.Theta.Statement
namespace ArtinSoluble.L.Model
variable {J : ArtinGalois.Fam.Base} {Δ : Main.Data J} {c : ArtinGalois.Fam.Coef J} {G : Main.Ground Δ c} {B : Base J.p} (M : Model G B)

theorem isDet {ρ} (hρ : R.IsRho M.Y ρ) :
    Rep.IsDet (D := M.setting) (ρ.map (algebraMap _ M.Y.𝕋W)) fun w => (M.Y.H w).map (algebraMap _ _) := Cut.isDet (D := M.setting) hρ _

variable {M} in
theorem Slices.heckeLaws (s : M.Slices) (h2 : Main.PartB2 Δ) : Rep.HeckeLaws s.X :=
  Cut.heckeLaws (D := M.setting) s.cut M.hecke (Fix.exists_refl h2 M.fits)

end ArtinSoluble.L.Model
