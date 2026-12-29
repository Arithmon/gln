import GaussianModel.ArthurParameters.Degeneration.Main
import GaussianModel.ArthurParameters.Degeneration.Orbifold.SquareAveraging
import GaussianModel.ArthurParameters.Ramified.HeckeBound
import GaussianModel.ArthurParameters.Ramified.Steinberg.Main
import GaussianModel.ArthurParameters.Ramified.Tempered.Main

namespace ArthurParameters

theorem generic_tempered_of_iwahori_fixed : GenericIwahoriTemperedness := Ramified.theoremF_of_decay fun G => Ramified.decay G fun _ => Ramified.heckeBound

end ArthurParameters
