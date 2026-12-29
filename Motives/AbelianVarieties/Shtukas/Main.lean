import Motives.AbelianVarieties.Shtukas.Scaling.Defs
import Motives.AbelianVarieties.Shtukas.Galois.Main
import Motives.AbelianVarieties.Shtukas.State.Main
import Motives.AbelianVarieties.Shtukas.Noise.Main
import Motives.AbelianVarieties.Shtukas.Average.Main
import Motives.AbelianVarieties.Shtukas.Chart.Nakayama
import Motives.AbelianVarieties.Shtukas.Chart.ShortAverage
import Motives.AbelianVarieties.Shtukas.Shtuka.Main
import Motives.AbelianVarieties.Shtukas.Packing.CountTheorem
import Motives.AbelianVarieties.Shtukas.LangTheorem.Main
import Motives.AbelianVarieties.Shtukas.FixedLattice.Main
import Motives.AbelianVarieties.Shtukas.Theta.Main

namespace ShtukaTheory

attribute [instance] elementFunctorNoiseTheory_holds

instance (W : HeightedPlaceSystem) [W.HasScaling] : W.HasLang := Lang.hasLang Count.countTheorem

instance (W : HeightedPlaceSystem) [W.HasScaling] : W.HasSpeed := W.hasSpeed

end ShtukaTheory
