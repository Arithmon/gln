import GaussianModel.FiniteCovers.Converse.GlobalFlags.Existence
import GaussianModel.FiniteCovers.Converse.GlobalFlags.Cells.Main
import GaussianModel.FiniteCovers.Converse.GlobalFlags.ThickBands.Main

namespace FiniteCoverTheory.Converse.Scene
open GaussianFoundations

instance {L : Lin} [World L] [Sheaves L] [Places L] {Z : Flow} (S : Scene L Z) : S.Laws := ⟨S.agree, fun q => S.alike q, fun q => S.thick q⟩

end FiniteCoverTheory.Converse.Scene
