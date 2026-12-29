import GaussianModel.AbcAndZeta.ModuloPrime.SpectralMeasure.Orbit.Diagonal
import GaussianModel.AbcAndZeta.ModuloPrime.ParabolicBundle.HarderNarasimhan.Frobenius
import GaussianModel.AbcAndZeta.ModuloPrime.SpectralMeasure.JetCurve
import GaussianModel.AbcAndZeta.ModuloPrime.DigitProfile.DigitWeight
import GaussianModel.AbcAndZeta.ModuloPrime.NearlyUniform.Defs
import GaussianModel.AbcAndZeta.Lift.Adelic.Reduction
import GaussianModel.AbcAndZeta.ModuloPrime.SpectralMeasure.Main
import GaussianModel.AbcAndZeta.ModuloPrime.SpectralMeasure.Vector
import GaussianModel.AbcAndZeta.Model.Gaussian.Model.ConditionalProjection
later_mathlib

open NumberField Discrete CatZeroCone EuclideanCone DigitHeight ModP ParabolicBundle Finset
  DigitWeight
open scoped NNReal RealInnerProductSpace

noncomputable section

variable {F : Type} [Field F] [NumberField F]

theorem PadicPoint.pointModP_map_toZModPow {O : Type*} [CommRing O] (v : PadicPoint O) {n : ℕ}
    (hn : n ≠ 0) (s : OnePoint O) :
    JetFlag.pointModP _ (s.map (v.toZModPow n)) = s.map v.toResidue := by
  cases s with
  | infty => rfl
  | coe s =>
    have residue : ((v.toZModPow n s).val : ZMod v.p) = PadicInt.toZMod (v.toPadicInt s) :=
      (ZMod.natCast_val _).trans (PadicInt.castHom_toZModPow hn _)
    exact congrArg OnePoint.some ((map_natCast (algebraMap _ _) _).symm.trans (congrArg _ residue))

instance AdelicModel.isModP_fibre (A : AdelicModel F) (v : ResiduePoint (𝓞 F)) :
    (A.fibre v).IsModP v.p where
  norm_sq_eq := by
    rw [← A.mapFiltration_filtration, ValuedModule.Reduction.norm_mapFiltration,
      A.isVarianceNormalized.norm_sq_eq]

instance (A : AdelicModel F) (v : PadicPoint (𝓞 F)) : (A.fibre v).IsModP v.p := A.isModP_fibre v
