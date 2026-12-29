import Reciprocity.RegularWeight.ClassFieldTheory.RayClassCharacters.SplitPlacesChebotarev
import Reciprocity.RegularWeight.Families.UnitTorsion.PowersOfSequenceIdeals
import Reciprocity.RegularWeight.AutomorphicForms.UnitaryCuspForms.IwahoriHeckeIdentity
import Reciprocity.RegularWeight.AutomorphicForms.UnitaryCuspForms.BlockScalar
import Reciprocity.RegularWeight.AutomorphicForms.UnitaryCuspForms.Level
import Reciprocity.RegularWeight.Families.BoundaryCohomology.TowerBounds
import Reciprocity.RegularWeight.Families.BoundaryCohomology.EigenvalueSpread
import Reciprocity.RegularWeight.HeckeAlgebras.ResidueFields.NullIdeal
import Reciprocity.RegularWeight.HeckeAlgebras.PatchedPoints.PointChoice
import Reciprocity.RegularWeight.HeckeAlgebras.KernelOperators.CommutationModuloIdeal
import Reciprocity.RegularWeight.HeckeAlgebras.KernelOperators.InducedModule
import Reciprocity.RegularWeight.HeckeAlgebras.SatakeValues.FullSymmetricFunctions
import Reciprocity.RegularWeight.HeckeAlgebras.KernelOperators.ApproximatePoints
import Reciprocity.RegularWeight.RepresentationTheory.Weights.WeightComparison
import Reciprocity.RegularWeight.Families.SiegelStratum.VanishingAtPrimes
import Reciprocity.RegularWeight.Families.Classicality.ConeAnnihilation
import Reciprocity.RegularWeight.PadicGroups.Iwahori.LocalDatum
import Reciprocity.RegularWeight.HeckeAlgebras.KernelOperators.Existence

namespace Classicality
namespace UnitTorsionInputs
open InteriorCohomologyKernel
theorem wtOf : WtOf := @UnitaryWeightComparison.wtOf_of @PadicWeightAtPlace.inEx_holds @PadicWeightAtPlace.weightCongruentOneAtDeepLevel_holds @PadicWeightAtPlace.unitaryWeightDescription_holds
theorem uCusp' (hC : T.ClS) (hS : T.IntSh) (hI : T.LevelIsInducedModule) (hV : T.UnitaryCohomologyVanishing) (hL : NonPolarizableAndCovers.IwahoriRefinements) (hG : ∀ [IwahoriModel.Rank], T.IwahoriGaloisDeterminant)
    (h2 : InteriorClassKillingTransfer) (h3 : KernelModuleIsInducedOfKernelLaw) : T.UCusp := by
  have hN : SingleLevelBound := @levNOfR_holds @NearbyCycles.kernelsCommute_holds @NearbyCycles.kernelModuleExists_holds @h2 @h3
  have hv : Lev := @asm_holds @wtOf @kerEx_holds @hN @genVal towerBaseRingChange_holds brF_holds ShMain.twOf
  have hc : Cls := @interiorCohomology_statement_of_baseRingChange towerBaseRingChange_holds brF_holds uFacts_holds
  have hs : SpreadNz := @eigenvalue_spread_of_nonzero_values @ApZ_holds
  exact @CuspidalPointAssembly.uCusp_of @hc @hs @hv towerLongExactSequence_holds twLaw_holds ShMain.twOf coef_holds intPt coneInt_holds finiteQuotient_holds
    hC monoA_holds monoF_holds intCl_holds kerLaw_holds intAdj hS @hI @hV (iwahoriHeckeIdentity_of_refinements hL) @hG sidonMultisetUnique_holds
end UnitTorsionInputs
end Classicality
