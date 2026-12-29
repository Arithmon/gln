import GaussianModel.SteinbergRankThree.Lamination.Cells.Profiles
import GaussianModel.SteinbergRankThree.Lamination.Space
import GaussianModel.SteinbergRankThree.PadicHalfSpace.VertexSections

noncomputable section

namespace SteinbergRankThree.Lam

open Half MeasureTheory
open scoped Pointwise

variable [Datum]

def vertexGroup : Subgroup Dˣ := (MulAction.stabilizer (GL (Fin 3) ℚ_[ℓ]) (region Hs 0)).comap unitMat

def vertexVolume : ℝ := (covolume (vertexGroup.map toGt) Gt).toReal

def chi : ℝ := exists_volume.choose

@[irreducible] def rate : ℝ := √(2 * chi * vertexVolume)

end SteinbergRankThree.Lam
