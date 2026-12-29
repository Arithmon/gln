import Functoriality.SmallRank.Statements.CMFields.AbelianSurfaceModularity
import Functoriality.SmallRank.Statements.AbelianSurfaces.GoodPrimes
open CategoryTheory AlgebraicGeometry
noncomputable section
namespace ModularityOverCMFields
def PotentialRMSurfaceLFunction : Prop := ∀ (A : Over (Spec (.of ℚ))) [GrpObj A], AbelianSurfaceModularity.IsProperSurface A → HasPotentialRealMultiplication A → ∃ T, AbelianSurfaceModularity.ModularOff A T
end ModularityOverCMFields
