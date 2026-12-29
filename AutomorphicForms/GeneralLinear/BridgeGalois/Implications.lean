import AutomorphicForms.GeneralLinear.BridgeTransfers.WeakTransfers
import AutomorphicForms.GeneralLinear.BridgeGalois.Equivalence
import Reciprocity.AllWeights.GaloisRepresentations.ElementaryDefinition.CuspFormOfStandard
import Reciprocity.AllWeights.GaloisRepresentations.ElementaryDefinition.CuspFormToStandard

namespace GeneralLinearForms.InfinitesimalCharacterComparison

theorem claim_of_algebraic_forms_have_representations (h : ∀ (F : Type) [Field F] [NumberField F], ReciprocityAllWeights.GaloisAwayFromEll.AlgebraicFormsHaveRepresentations F) : Claim := toClaim AdelicTransferComparison.cusps ReciprocityAllWeights.RankinSelbergTransfers.galTo h
theorem algebraic_forms_have_representations_of_claim (h : Claim) : ∀ (F : Type) [Field F] [NumberField F], ReciprocityAllWeights.GaloisAwayFromEll.AlgebraicFormsHaveRepresentations F := ofClaim AdelicTransferComparison.cusps ReciprocityAllWeights.RankinSelbergTransfers.galFrom h

end GeneralLinearForms.InfinitesimalCharacterComparison
