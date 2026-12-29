import GaussianModel.SteinbergForms.TrueCovers.Main
import GaussianModel.SteinbergForms.TrueCovers.Spin.Main
import GaussianModel.SteinbergForms.Definite.WangSpecialCase.Main
import GaussianModel.SteinbergForms.Main

namespace SteinbergForms.Final

instance : Actual.RankAtLeast := Actual.rankAtLeast geometry

instance : Actual.RankAtMost := ⟨fun h a => Definite.rank_le h a _⟩

instance : Actual.HasCovers := Actual.hasCovers geometry

theorem trueClaims : Statement.UnconditionalRiemannHypotheses := Actual.trueClaims claims

theorem trueCovers : Statement.TrueCovers := Actual.trueCovers

theorem trueRationalClaims : Statement.RationalGivenBaseChangeJacquetLanglands := Actual.trueRationalClaims

theorem trueRationalCovers : Statement.TrueRationalCovers := Actual.trueRationalCovers

end SteinbergForms.Final
