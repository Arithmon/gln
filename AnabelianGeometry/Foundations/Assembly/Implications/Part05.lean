import AnabelianGeometry.Foundations.Heights.FunctionFieldHeight.Main
import AnabelianGeometry.Foundations.Heights.FunctionFieldHeight.HeightOnProducts
import AnabelianGeometry.Foundations.Assembly.Hypotheses.Conjunction

theorem PadicSections.G.AssembledImplicationsFifth.holds : PadicSections.G.HypothesisConjunction.PHt :=
  ⟨PadicSections.G.ZarhinThetaJacobians.ht_of,
    PadicSections.G.ZarhinThetaJacobians.heightAdditiveOnProducts_of⟩
