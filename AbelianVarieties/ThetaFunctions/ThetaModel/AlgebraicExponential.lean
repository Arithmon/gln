import AbelianVarieties.ThetaFunctions.Computability.Primes
import AbelianVarieties.ThetaFunctions.Exponential.EtaleChart
import AbelianVarieties.ThetaFunctions.FieldEmbeddings.AlgebraicImage
import AbelianVarieties.ThetaFunctions.ThetaSeries.TorsionValues

set_option linter.unusedSectionVars false
open Module Matrix AnalyticThetaSeries.K Five
noncomputable section
namespace ThetaUniformization.K

theorem exists_ex (e : Qb →+* ℂ) : ∃ E : ℚ → Qb, ∀ t, e (E t) = ex t := by
  choose E hE using fun t : ℚ => mem_range_of_isAlgebraic_rat e (ThetaTorsionValues.ex_alg t)
  exact ⟨E, hE⟩

end ThetaUniformization.K

end
