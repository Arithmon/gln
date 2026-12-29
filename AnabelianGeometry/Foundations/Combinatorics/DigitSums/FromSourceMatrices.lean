import Mathlib
import AnabelianGeometry.Foundations.Combinatorics.DigitSums.FromDigitPatterns
import AnabelianGeometry.Foundations.Combinatorics.DigitPatterns.Main
import AnabelianGeometry.Foundations.LFunctions.ReciprocalRoots.Main
import AnabelianGeometry.Foundations.Assembly.WordOperators.FixedFromSourceMatrices

namespace PadicSections
namespace G
namespace WittIntegralReciprocalRoots

open KummerReductionSourceData DigitBackgroundSet

theorem coreM_of_fixedWordsExistence (hF : FixedWordsExistence) : CoreM :=
  coreM_of_parts (fun {K} _ => d6b_holds (K := K)) rootsLeaf_holds hF

theorem coreM_of_srcB (h0 : IdempotentCornerMaps.S0) (hR : Hzk.R1c) (hB : WordOperatorStatements.SourceMatrixBound) : CoreM :=
  coreM_of_fixedWordsExistence (WordOperatorStatements.fixedWordsExistence_of_srcB h0 hR hB)

end WittIntegralReciprocalRoots
end G
end PadicSections
