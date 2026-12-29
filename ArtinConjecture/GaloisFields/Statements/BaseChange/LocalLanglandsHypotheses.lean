import ArtinConjecture.GaloisFields.Statements.BaseChange.ParameterComparison
import Functoriality.Statements.Statements.AutomorphicRepresentations.FormalSumStatements
import Functoriality.Statements.Statements.LocalLanglands.Consistency
import Functoriality.Statements.Statements.LocalLanglands.FactorsOfPairs
import Functoriality.SmallRank.AutomorphicForms.CyclicBaseChange.Statement
set_option autoImplicit false
namespace ArtinGalois.LocalGlobalInputs
structure Lent2 : Prop where
  auxiliaryHypotheses₃ : AutomorphicRepComparison.AutomorphicHypotheses
  liftC : AutomorphicRepComparison.CuspidalModelLifting
  liftS : AutomorphicRepComparison.FormalSumModelLifting
  models : AutomorphicRepComparison.Models
  inn : AutomorphicTensorProduct.In
  ac : CyclicBaseChange.C.ArthurClozel₂ CyclicBaseChange.C.TCx
  cogdellPiatetskiShapiroConverse₃ : CyclicBaseChange.C.ConverseTheoremEntire
  archimedeanBoundAllTwists_holds : CyclicBaseChange.C.ArchimedeanBoundAllTwists
  pq : CyclicBaseChange.C.SmallParametersDetermined
  checks : LocalCorrespondence.Checks
  further : LocalCorrespondence.Further
  cond : WeilDeligneDictionary.Conductors
end ArtinGalois.LocalGlobalInputs
