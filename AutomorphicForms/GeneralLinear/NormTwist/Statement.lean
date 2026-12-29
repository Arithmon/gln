import AutomorphicForms.GeneralLinear.SatakeUniqueness.Statement
import AutomorphicForms.GeneralLinear.SatakeSystems.SatakeHeights
import AutomorphicForms.GeneralLinear.Background.LevelAtFiniteSet
import AutomorphicForms.GeneralLinear.GodementJacquet.TwistsTranslateSpan

open NumberField IsDedekindDomain Filter Complex RamanujanSelberg
open scoped Classical

noncomputable section
namespace GeneralLinearForms.NormTwist
open GeneralLinearForms.SatakeSystemBackground GeneralLinearForms.LargePlaceSets

def St_twInf : Prop := ∀ (F : Type) [Field F] [NumberField F] (f : Form F) (S : Finset (Pl F)) (a : Sys F) (t : ℝ), Par f S a → ∃ f' : Form F, f'.n = f.n ∧ Par f' S (tw a fun v => qs v (t * I)) ∧
  ∀ τ l, HasInfinitesimalCharacter τ f.φ l → HasInfinitesimalCharacter τ f'.φ (l.map (· + t * I))

end GeneralLinearForms.NormTwist
