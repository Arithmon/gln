import GaussianModel.FormsAsCovers.MainTheorem.Robustness.FormalSheaves.FlowToScaleOne
import GaussianModel.FormsAsCovers.MainTheorem.Robustness.FormalSheaves.Graded.Main
import GaussianModel.FormsAsCovers.ShtukaSquare.ThickPoint.Main

namespace FormsAsCovers.Summit.Robustness

open GaussianFoundations GaussianFoundations.Galois Grand FormsAsCovers.Blur

theorem thickens {L : Lin} [World L] [Arith L] {n : ℕ} [HasField n] [NeZero n] [NeZero (2 * frank n - 2)] (c : Blur.ModuleRanks.Setup L n) : InteriorSmoothing c :=
  (grades c).thickens fun _ m => (Thick.isThick c.generated c.mem m).1

end FormsAsCovers.Summit.Robustness
