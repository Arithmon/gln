import AbelianVarieties.ThetaFunctions.Algebraization.UniformizationDefs
import AbelianVarieties.ThetaFunctions.Algebraization.LawPart02
import AbelianVarieties.ThetaFunctions.Algebraization.PolynomialLemmas
import AbelianVarieties.ThetaFunctions.Galois.PowerFixes
import AbelianVarieties.ThetaFunctions.GeometricPoints.Defs

namespace AnalyticThetaSeries

open Five
variable {p : ℕ} [Fact p.Prime]

theorem kap_emb {Ω : Type} [Field Ω] [CharZero Ω] (e e' : Qb →+* Ω) :
    ∃ σ : RingAut Qb, ∀ z, e (σ z) = e' z := by
  have : IsAlgClosure ℚ Qb := ⟨inferInstance, AlgebraicClosure.isAlgebraic ℚ⟩
  have : IsGalois ℚ Qb := IsAlgClosure.isGalois ℚ Qb
  let _ : Algebra Qb Ω := e.toAlgebra
  have : IsScalarTower ℚ Qb Ω := IsScalarTower.of_algebraMap_eq' (Subsingleton.elim _ _)
  exact ⟨(e'.toRatAlgHom.restrictNormal' Qb).toRingEquiv,
    fun z => e'.toRatAlgHom.restrictNormal_commutes Qb z⟩

end AnalyticThetaSeries
