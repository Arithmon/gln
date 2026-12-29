import ArtinConjecture.SolubleLayers.CharacterMainConjecture.HolomorphicIdentity.RegularPoint
import ArtinConjecture.SolubleLayers.PadicPeriods.StationaryPhase.Main
import ArtinConjecture.SolubleLayers.Main.AxisData
import ArtinConjecture.SolubleLayers.Main.LargeScalars
import ArtinConjecture.SolubleLayers.Lagrangians.SecondIdentityFromFirst
import ArtinConjecture.SolubleLayers.Lagrangians.TotallyComplex
import ArtinConjecture.SolubleLayers.Main.BoundaryData.InvolutionAxis
import ArtinConjecture.SolubleLayers.ZetaCocycles.Witt
import ArtinConjecture.SolubleLayers.Main.Periods
import ArtinConjecture.SolubleLayers.CharacterMainConjecture.OrdinaryMainConjecture
import ArtinConjecture.SolubleLayers.CharacterMainConjecture.TameTorusMainConjecture
import ArtinConjecture.SolubleLayers.ZetaCocycles.KroneckerCocycle.StandardData
import ArtinConjecture.SolubleLayers.PadicPeriods.Statement
import ArtinConjecture.GaloisFields.Statements.GlobalData.Basic
import ArtinConjecture.GaloisFields.Statements.Rigidity.ContinuousModels
import ArtinConjecture.GaloisFields.Statements.MainTheorems.ExactReciprocity
namespace ArtinSoluble.Main
section
variable {p : ℕ} [Fact p.Prime] {Bz : Z.Base p} {F : Z.Flip Bz}

theorem Part.Z_period (B : ArtinGalois.Fam.Base) : ∃ Bz : Z.Base B.p, Bz.Fits ∧ Bz.IsStd := Periods.exists_base B
theorem Part.Z_coeffs (Bz : Z.Base p) : Nonempty (Z.Coeffs Bz) := Z.nonempty_coeffs Bz
variable (p) in
noncomputable def kzero : ℕ := sInf {k₀ | ∀ (Bz : Z.Base p) (F : Z.Flip Bz), Bz.IsStd → F.IsStd → T.TotallyComplexCase F k₀}
end

def Cond.steep (k₀ : ∀ (p : ℕ) [Fact p.Prime], ℕ) : Cond := fun p _ d1 _ _ d4 _ _ _ d8 => d8.Spread ∧ k₀ p ≤ d4.κ ∧ BoundaryDataConstruction.Second d1
end ArtinSoluble.Main
