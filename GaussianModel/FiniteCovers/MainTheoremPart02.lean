import GaussianModel.FiniteCovers.MainTheoremPart01
import GaussianModel.FiniteCovers.Assembly.Purity.WeilNumbers
import GaussianModel.FiniteCovers.Assembly.Purity.AllPrimes

namespace FiniteCoverTheory.Main
open Statement

theorem weil : Covers.Weil := Join.weil

theorem good_primes : Covers.GoodPrimes := Join.goodPrimes

theorem weil_numbers : WeilNumbers := Join.weilNumbers weil

end FiniteCoverTheory.Main
