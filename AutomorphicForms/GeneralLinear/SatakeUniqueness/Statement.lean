import AutomorphicForms.GeneralLinear.DirichletAnalysis.DividingOutZeros
import AutomorphicForms.GeneralLinear.ClosedFamilies.Statement
import AutomorphicForms.GeneralLinear.PeriodLemmas.FactorizableFunctions
import AutomorphicForms.GeneralLinear.SatakeSystems.ProductsAndLifts
import AutomorphicForms.GeneralLinear.Background.NearlyEquivalentForms

open NumberField IsDedekindDomain Filter Complex RamanujanSelberg
open scoped Classical

noncomputable section
namespace GeneralLinearForms.SatakeUniqueness
open GeneralLinearForms.SatakeSystemBackground GeneralLinearForms.LargePlaceSets

def SatakeParametersUnique₂ : Prop := ∀ (F : Type) [Field F] [NumberField F] (f : Form F) (v : Pl F) (a b : Multiset ℂ), Sat v f.φ a → Sat v f.φ b → a = b

def IsobaricMembersHaveSystems : Prop := ∀ (F : Type) [Field F] [NumberField F] (S : Finset (Pl F)) (W : RealIsobaricSum F) (γ : Sys F), (∀ v ∉ S, W.HasIsobaricSatakeParameters v (γ v)) → ∃ w : Fin W.r → Sys F, ∀ j, Par (W.f j) S (w j)

end GeneralLinearForms.SatakeUniqueness
