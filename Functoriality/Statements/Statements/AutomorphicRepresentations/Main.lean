import Functoriality.Statements.Statements.AutomorphicRepresentations.CuspidalTransfers
import Functoriality.Statements.Statements.AutomorphicRepresentations.Consistency
import Functoriality.Statements.AutomorphicForms.Cuspidality.RepresentationStatement
import Functoriality.Statements.Statements.LocalLanglands.GenericAndRegular
import Functoriality.Statements.ArchimedeanParameters.CombinedStatement
import Functoriality.Statements.Statements.AdmissibleFields.HypothesisExamples
namespace AutomorphicRepresentation
def Functoriality : Prop := Main ∧ (RigidityForMatch fun rec _ _ _ _ => Rep.Rec rec) ∧ TransferCuspidality.R.Main
def AllChecks : Prop := Checks ∧ ParameterConsistency ∧ FamLink ∧ RelUnique ∧ CuspidalityCriterion ∧ WeilDeligneDictionary.Main ∧ ArchimedeanLanglandsParameter.ArchimedeanReciprocityForReps ∧
  AdmissibleField.CheckFields ∧ AdmissibleField.CheckKernel
end AutomorphicRepresentation
