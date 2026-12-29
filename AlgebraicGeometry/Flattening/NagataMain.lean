import AlgebraicGeometry.Flattening.Main
import AlgebraicGeometry.Flattening.AffineBlowup
import AlgebraicGeometry.Flattening.Modification
import AlgebraicGeometry.Flattening.Extension.Part02
import AlgebraicGeometry.Flattening.StrictTransform
import AlgebraicGeometry.Flattening.Graph
import AlgebraicGeometry.Flattening.Separation.Main
import AlgebraicGeometry.Flattening.OpenSubschemes.Part01
import AlgebraicGeometry.Flattening.OpenSubschemes.Part03
import AlgebraicGeometry.Flattening.Gluing.Main
import AlgebraicGeometry.Flattening.Nagata

universe u

namespace FlatteningTheory

theorem nagata : HeadNagata.{u} := by
  obtain ⟨⟨_, _, _, _, _, _, _, _, _, _, _⟩, _, _, _, _, _⟩ := rows.{u}
  have : RowAff.{u} := by apply rowAff <;> assumption
  have : RowModify.{u} := by apply rowModify <;> assumption
  have : RowExt2.{u} := by apply rowExt2 <;> assumption
  have : RowStrict.{u} := by apply rowStrict <;> assumption
  have : RowGraph.{u} := by apply rowGraph <;> assumption
  have : RowPersist.{u} := by apply rowPersist <;> assumption
  have : RowSep.{u} := by apply rowSep <;> assumption
  have : RowOpen1.{u} := by apply rowOpen1 <;> assumption
  have : RowOpen2.{u} := by apply rowOpen2 <;> assumption
  have : RowJoin.{u} := by apply rowJoin <;> assumption
  apply headNagata <;> assumption

end FlatteningTheory
