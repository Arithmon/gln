import Motives.AbelianVarieties.Shtukas.Theta.Sections.Main
import Motives.AbelianVarieties.Shtukas.Theta.GaussianFlags.Main
import Motives.AbelianVarieties.Shtukas.Theta.UpperBound.Main
import Motives.AbelianVarieties.Shtukas.Theta.LowerBound.Main
import Motives.AbelianVarieties.Shtukas.Theta.Lattices.Main
import Motives.AbelianVarieties.Shtukas.Theta.Homomorphisms.Main

namespace ShtukaTheory.Theta

theorem theorem_of_counts [StateTheory] [ElementFunctorNoiseTheory] [HeightAverageLaws] (𝒲 : HeightedPlaceSystem) [HasCounts 𝒲] : Theorem 𝒲 :=
  have := core 𝒲
  theorem_of_core 𝒲

end ShtukaTheory.Theta
