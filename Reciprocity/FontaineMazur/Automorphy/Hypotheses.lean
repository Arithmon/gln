import Functoriality.SmallRank.Statements.GaloisRepresentations.ConjugateSelfDual
import Functoriality.SmallRank.Statements.SolubleTransfers.Statement
import Reciprocity.FontaineMazur.Automorphy.AuxiliaryFields.Artin

namespace FontaineMazurTheory.Automorphy

class Borrowed : Prop where
  monomialArtin : Fields.MonomialArtin
  galWeak : UnitaryTraceFormula.GalWeak
  abelian : ∀ (E : Type) [Field E] [NumberField E] [NumberField.IsCMField E] [IsAbelianGalois ℚ E], RamanujanSelberg.C1 ℚ E ∧ RamanujanSelberg.BaseChangeExists ℚ E

end FontaineMazurTheory.Automorphy
