import AbelianVarieties.ThetaFunctions.Assembly.Lemmas
import AbelianVarieties.ThetaFunctions.GeometricPoints.AlgebraicMapDefs
import AbelianVarieties.ThetaFunctions.Exponential.DifferentialsBaseChange
import AbelianVarieties.ThetaFunctions.FieldEmbeddings.CountableSubfield
import AbelianVarieties.ThetaFunctions.FieldEmbeddings.FixedElements
import AbelianVarieties.ThetaFunctions.FieldEmbeddings.ComplexAutomorphisms

namespace AnalyticThetaSeries.K

open MvPolynomial
variable {A ι κ : Type} [CommRing A]

theorem exists_embed {F Ω : Type} [Field F] [Countable F] [Field Ω] [IsAlgClosed Ω]
    (i : F →+* ℂ) (e : F →+* Ω) {X : Set Ω} (hX : X.Countable) :
    ∃ (L : Type) (_ : Field L) (_ : IsAlgClosed L) (e' : F →+* L) (f : L →+* Ω) (g : L →+* ℂ),
      f.comp e' = e ∧ g.comp e' = i ∧ X ⊆ f.range := by
  exact exists_algClosed_subfield_embedding_complex i e hX

end AnalyticThetaSeries.K
