import Motives.AbelianVarieties.ClassicalResults.Families.Properties.Defs
import Motives.AbelianVarieties.ClassicalResults.Curves.DivisionTower.Defs
import Motives.AbelianVarieties.ClassicalResults.Motives.Untwisting.Defs
import Results.Clauses.AbelianVarieties.Statements.AlgebraicSteps

namespace AbelianMotives.ClassicalResults₂

structure Known₁ : Prop where
  faltings : MainClauses.AbelianCuspForms.Faltings
  untwist : Hodge.Untwist 2
  moduli : ∃ M : Moduli' 2, ∀ g, 0 < g → Curves.HasCurves' (M.family g)

end AbelianMotives.ClassicalResults₂
