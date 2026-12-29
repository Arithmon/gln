import Reciprocity.LocalLanglands.GodementJacquet.Measure
import Reciprocity.LocalLanglands.GodementJacquet.TorusIntegral
import Reciprocity.LocalLanglands.GodementJacquet.IntegralComparison
import Reciprocity.LocalLanglands.GodementJacquet.WhittakerFunctionals
import Reciprocity.LocalLanglands.GodementJacquet.HigherRank
import Reciprocity.LocalLanglands.GodementJacquet.RankOne
import Reciprocity.LocalLanglands.GodementJacquet.Tensor
import Reciprocity.LocalLanglands.GodementJacquet.RankinSelbergProduct
import Reciprocity.LocalLanglands.GodementJacquet.ParameterFactors

namespace LocalLanglandsTheory

theorem godementJacquetIntegrals_holds : GodementJacquetIntegrals := godementJacquetIntegrals_of j_measure j_torus

theorem godementJacquetAndParameter_of (given : J_given) : GodementJacquetAndParameter :=
  have h := godementJacquet_of (j_high given godementJacquetIntegrals_holds j_model) (j_one given j_measure godementJacquetIntegrals_holds j_model)
  ⟨h, rec_of j_model h⟩

theorem godementJacquetPairFactors_of (given : J_given) : GodementJacquetPairFactors := fun h D hD =>
  pairs_of h.1 ((godementJacquetAndParameter_of given).2 h.1) (j_product j_tensor h D hD)

end LocalLanglandsTheory
