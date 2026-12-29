import Reciprocity.FontaineMazur.Cover.Curve
import Reciprocity.FontaineMazur.Cover.Marks
import Reciprocity.FontaineMazur.BaseCurve.Limit
import Reciprocity.FontaineMazur.Marks.Limit
import Reciprocity.FontaineMazur.Cover.Sheet.Main
import Reciprocity.FontaineMazur.Cover.Ideal.Main
import Reciprocity.FontaineMazur.Cover.FreeDivisor.Main
import Reciprocity.FontaineMazur.Cover.Product.BoundedSlopes
import Reciprocity.FontaineMazur.Cover.Quadratic.Heights
import Reciprocity.FontaineMazur.Cover.Quadratic.JetSlopes
import Reciprocity.FontaineMazur.Cover.DegreeLowering.Main

namespace FontaineMazurTheory.Cover

theorem exists_curve {K : Type} [Group K] [SheetGroup K] {Λ : DepthSpace} {P : PrimeDepths Λ} {law : FrobeniusLaw K}
    {V : Places P law} {G : Ground Λ} (base : G.HasBaseCurve P) (marks : G.HasMarks V (Set.Ici 0)) :
    ∃ (Λ' : DepthSpace) (G' : Ground Λ') (φ : DepthHom Λ Λ') (Q : Form K), G.IsIteratedLimit G' φ ∧ G'.HasCurve (V.map φ) Q := by
  obtain ⟨_, G₁, φ₁, l₁, marks⟩ := marks.exists_ground_hasMarks_univ
  obtain ⟨_, G₂, φ₂, l₂, weak⟩ := exists_weakCurve (base.hasBaseCurve_of_isIteratedLimit l₁) marks
  obtain ⟨_, G₃, φ₃, l₃, weak, free⟩ := weak.exists_freeBumps
  have bounded := free.smallAreFree.hasBoundedSlopes
  obtain ⟨Q, heights⟩ := bounded.exists_form weak
  obtain ⟨_, G₄, φ₄, l₄, curve⟩ := (heights.hasSlopes bounded).exists_curve weak
  exact ⟨_, G₄, _, Q, ((l₁.trans l₂).trans l₃).trans l₄, curve⟩

end FontaineMazurTheory.Cover
