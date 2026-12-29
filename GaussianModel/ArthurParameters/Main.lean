import GaussianModel.ArthurParameters.TraceBound.Main
import GaussianModel.ArthurParameters.BaseChange.Main
import GaussianModel.ArthurParameters.Degeneration.Main
import GaussianModel.ArthurParameters.Degeneration.Orbifold.SquareAveraging
import GaussianModel.ArthurParameters.Spectrum.Main

namespace ArthurParameters

theorem ramanujan_conjecture_arthur_form : ArthurRamanujanSplitReductive := theoremA_of_higher_rank fun G rank => Bound.arthur rank (Change.baseChange G)

end ArthurParameters
