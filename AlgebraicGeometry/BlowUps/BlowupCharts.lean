import AlgebraicGeometry.BlowUps.Defs
import AlgebraicGeometry.Flattening.Blowup
import AlgebraicGeometry.Flattening.Chow.Main
import AlgebraicGeometry.Flattening.CartierDivisor
import AlgebraicGeometry.Flattening.Chart
import AlgebraicGeometry.Flattening.Comap
import AlgebraicGeometry.Flattening.BlowupGluing
import AlgebraicGeometry.Flattening.OpenBlowupPieces
import AlgebraicGeometry.Flattening.Proper

open CategoryTheory AlgebraicGeometry FlatteningTheory

universe u

namespace BlowUps

theorem blowup : HeadBlowup.{u} := by
  have : RowComap.{u} := by apply rowComap <;> assumption
  have : CartierLocalCriterion.{u} := by apply rowCart <;> assumption
  have : RowCover.{u} := by apply rowCover <;> assumption
  have : RowChart.{u} := by apply rowChart <;> assumption
  have : RowPieceOpen.{u} := by apply rowPieceOpen <;> assumption
  have : RowPieceGlue.{u} := by apply rowPieceGlue <;> assumption
  have : RowProper.{u} := by apply rowProper <;> assumption
  apply headBlowup <;> assumption

theorem cover (hC : HeadChowNoeth.{u}) {k : Type u} [Field k] {W : Scheme.{u}} [IsIntegral W]
    (g : W ⟶ Spec (.of k)) [IsProper g] :
    ∃ (W' : Scheme.{u}) (c : W' ⟶ W) (U : W.Opens), IsIntegral W' ∧ IsProper c ∧ IsHProjective (c ≫ g) ∧
      (U : Set W).Nonempty ∧ IsIso (c ∣_ U) ∧ Dense ((⇑c) ⁻¹' (U : Set W)) := by
  obtain ⟨W', c, ⟨-, h2, -, -, h5⟩, ⟨U, hU, hd, hi⟩, -, -, hint⟩ := hC _ W g
  exact ⟨W', c, U, hint inferInstance, h2, h5 inferInstance, hU.nonempty, hi, hd⟩

end BlowUps
