import AutomorphicForms.GeneralLinear.BridgeTransfers.WeakTransfers
import Reciprocity.AllWeights.AutomorphicForms.AdmissibleFields.ExistenceEquivalence
import Reciprocity.AllWeights.GaloisRepresentations.ElementaryDefinition.CuspFormOfStandard

theorem ReciprocityAllWeights.AdmissibleFields₃.claim_of_existence (h : ∀ (F : Type) [Field F] [NumberField F], GeneralLinearForms.AdelicTransferComparison.AlmostEverywhereInductionTransfer ℚ F → GeneralLinearForms.AdelicTransferComparison.UnramifiedBaseChangeTransfer ℚ F →
    ReciprocityAllWeights.GaloisAwayFromEll.AlgebraicFormsHaveRepresentations F) : ReciprocityAllWeights.AdmissibleFields₃.Claim := ReciprocityAllWeights.AdmissibleFields₃.toClaim GeneralLinearForms.AdelicTransferComparison.cusps ReciprocityAllWeights.RankinSelbergTransfers.galTo h
