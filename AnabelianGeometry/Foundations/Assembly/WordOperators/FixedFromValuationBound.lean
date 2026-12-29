import Mathlib
import AnabelianGeometry.Foundations.Assembly.WordOperators.FixedFromSourceMatrices
import AnabelianGeometry.Foundations.Lattices.WordOperators.SourceReduction
import AnabelianGeometry.Foundations.Lattices.MinimalRank.Main
import AnabelianGeometry.Foundations.Lattices.MinimalRank.Bound
import AnabelianGeometry.Foundations.Lattices.IdempotentConjugation.Main
import AnabelianGeometry.Foundations.LinearAlgebra.WordOperators.TraceSwap
import AnabelianGeometry.Foundations.Families.IdempotentTower.RestrictedOperator
import AnabelianGeometry.Foundations.LocalFields.WittRing.Completeness

noncomputable section

namespace PadicSections
namespace G
namespace WordOperatorStatements

theorem fixedWordsExistence_of_mu (hU : PatternValuationBound) : WittIntegralReciprocalRoots.FixedWordsExistence :=
  fixedWordsExistence_of_srcB RestrictedOperator.s0_holds Hzk.R1c_holds
    (sourceMatrixBound_of_idempotent_conjugate_bound_swap (minimalRankIdempotent_of_minimalRankBound Hzk.R1c_holds (MinimalRankBoundFinite.hBMinBd_of Hzk.R1c_holds))
      (hBConj_of Hzk.R1c_holds) hU trace_power_swap_holds)

end WordOperatorStatements
end G
end PadicSections
