import AnabelianGeometry.Foundations.Assembly.KummerReduction.FromHypotheses
import AnabelianGeometry.Foundations.LFunctions.ModEllCongruence.Main
import AnabelianGeometry.Foundations.Combinatorics.DigitSums.Main
import AnabelianGeometry.Foundations.Assembly.WordOperators.TargetExistence
import AnabelianGeometry.Foundations.Assembly.WordOperators.CornerMonoidTheorem
import AnabelianGeometry.Foundations.Assembly.FrobeniusModels.FromDigitWordLemma

namespace PadicSections

theorem h0_holds : G.FiniteFieldElementStatement :=
  G.h0_of_open G.LPolynomialComparison.reductionHypothesisOfKummer_holds (G.ModelFactsAllLevels.modelsAfterBaseChange'_of_lemK G.Hzk.LemK2_holds) G.Hzk.TgtEx_holds
    G.WittIntegralReciprocalRoots.coreM_holds

end PadicSections
