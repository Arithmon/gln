import AutomorphicForms.GeneralLinear.Background.FieldClasses
import AutomorphicForms.GeneralLinear.Background.NearlyEquivalentForms
import AutomorphicForms.GeneralLinear.Background.TransferHypotheses
import AutomorphicForms.GeneralLinear.Background.DiagonalCharacterForms

open NumberField IsDedekindDomain Filter Complex RamanujanSelberg
open scoped Classical

noncomputable section
namespace GeneralLinearForms.FieldsBelow
open GeneralLinearForms.SatakeSystemBackground GeneralLinearForms.LargePlaceSets

def RiemannHypothesisAlongTransfers : Prop := ∀ (k L : Type) [Field k] [NumberField k] [Field L] [NumberField L] [Algebra k L], StF k L → RiemannHypothesisCuspForms k → RiemannHypothesisCuspForms L

end GeneralLinearForms.FieldsBelow
