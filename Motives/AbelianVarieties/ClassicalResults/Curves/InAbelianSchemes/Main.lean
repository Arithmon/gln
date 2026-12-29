import Motives.AbelianVarieties.ClassicalResults.AbelianVarieties.NormalGeneration.MultiplicationFormula
import Motives.AbelianVarieties.ClassicalResults.AbelianVarieties.NormalGeneration.LevelSix
import Motives.AbelianVarieties.ClassicalResults.AbelianVarieties.NormalGeneration.TranslatesGenerate
import Motives.AbelianVarieties.ClassicalResults.AbelianVarieties.NormalGeneration.CanonicalToClassical
import Motives.AbelianVarieties.ClassicalResults.AbelianVarieties.NormalGeneration.FrobeniusDimension
import Motives.AbelianVarieties.ClassicalResults.AbelianVarieties.NormalGeneration.SegreProducts
import Motives.AbelianVarieties.ClassicalResults.AbelianVarieties.NormalGeneration.KoizumiTheorem
import Motives.AbelianVarieties.ClassicalResults.AbelianVarieties.NormalGeneration.LefschetzImmersion
import Motives.AbelianVarieties.ClassicalResults.Schemes.AffineLemmas.HomogeneousNullstellensatz
import Motives.AbelianVarieties.ClassicalResults.Schemes.AffineLemmas.CramerRule
import Motives.AbelianVarieties.ClassicalResults.Schemes.AffineLemmas.GenericSmoothness
import Motives.AbelianVarieties.ClassicalResults.Schemes.AffineLemmas.AffineBertini
import Motives.AbelianVarieties.ClassicalResults.Schemes.AffineLemmas.JacobianCriterion
import Motives.AbelianVarieties.ClassicalResults.Schemes.AffineLemmas.Nakayama
import Motives.AbelianVarieties.ClassicalResults.Schemes.AffineLemmas.LinePreimageConnected
import Motives.AbelianVarieties.ClassicalResults.Schemes.AffineLemmas.SmoothConnectedDomain
import Motives.AbelianVarieties.ClassicalResults.Schemes.AffineLemmas.ValuationRing
import Motives.AbelianVarieties.ClassicalResults.Schemes.AffineLemmas.QExpansionPrinciple
import Motives.AbelianVarieties.ClassicalResults.Curves.InAbelianSchemes.RepresentingRings
import Motives.AbelianVarieties.ClassicalResults.Curves.InAbelianSchemes.RepresentingRingsSmooth
import Motives.AbelianVarieties.ClassicalResults.Schemes.AffineLemmas.ModelBaseChange
import Motives.AbelianVarieties.ClassicalResults.Curves.InAbelianSchemes.BertiniBasePoint
import Motives.AbelianVarieties.ClassicalResults.Curves.Pencils.OpenCondition
import Motives.AbelianVarieties.ClassicalResults.Curves.Pencils.FiniteProjection
import Motives.AbelianVarieties.ClassicalResults.Curves.Pencils.Etale
import Motives.AbelianVarieties.ClassicalResults.Curves.Pencils.TaylorExpansions
import Motives.AbelianVarieties.ClassicalResults.Curves.Pencils.PoleCount
import Motives.AbelianVarieties.ClassicalResults.Curves.InAbelianSchemes.LaurentExpansions
import Motives.AbelianVarieties.ClassicalResults.Curves.InAbelianSchemes.IrreducibleCovers
import Motives.AbelianVarieties.ClassicalResults.Curves.InAbelianSchemes.PencilDegree
import Motives.AbelianVarieties.ClassicalResults.Curves.InAbelianSchemes.BranchLocus
import Motives.AbelianVarieties.ClassicalResults.Curves.InAbelianSchemes.LocalParameter
import Motives.AbelianVarieties.ClassicalResults.Curves.InAbelianSchemes.IntegralDependence
import Motives.AbelianVarieties.ClassicalResults.Curves.InAbelianSchemes.DirectLimit
import Motives.AbelianVarieties.ClassicalResults.Curves.InAbelianSchemes.TowerTranslations
import Motives.AbelianVarieties.ClassicalResults.Curves.TowerOfCovers.GaloisCovers
import Motives.AbelianVarieties.ClassicalResults.Curves.TowerOfCovers.GenericFibre
import Motives.AbelianVarieties.ClassicalResults.Curves.TowerOfCovers.IntegralModel
import Motives.AbelianVarieties.ClassicalResults.Curves.TowerOfCovers.GoodReduction
import Motives.AbelianVarieties.ClassicalResults.Curves.TowerOfCovers.CongruentMembers
import Motives.AbelianVarieties.ClassicalResults.Curves.InAbelianSchemes.ParameterInverse
import Motives.AbelianVarieties.ClassicalResults.Curves.InAbelianSchemes.InvariantDifferentials
import Motives.AbelianVarieties.ClassicalResults.Curves.InAbelianSchemes.ThetaAlgebraic
import Motives.AbelianVarieties.ClassicalResults.Curves.TowerOfCovers.ComplexPoints
import Motives.AbelianVarieties.ClassicalResults.Curves.InAbelianSchemes.MultiplicationSystem
import Motives.AbelianVarieties.ClassicalResults.Curves.InAbelianSchemes.MultiplicationForms
import Motives.AbelianVarieties.ClassicalResults.Curves.InAbelianSchemes.DuplicationFormula
import Motives.AbelianVarieties.ClassicalResults.Curves.InAbelianSchemes.ShrinkingBase
import Motives.AbelianVarieties.ClassicalResults.Curves.InAbelianSchemes.PatchOfModel
import Motives.AbelianVarieties.ClassicalResults.AbelianVarieties.ProjectiveModels.SegreEmbedding
import Motives.AbelianVarieties.ClassicalResults.AbelianVarieties.ProjectiveModels.DefiningForms
import Motives.AbelianVarieties.ClassicalResults.AbelianVarieties.ProjectiveModels.AbelianSchemeModel
import Motives.AbelianVarieties.ClassicalResults.AbelianVarieties.ProjectiveModels.FamilyModel
import Motives.AbelianVarieties.ClassicalResults.AbelianVarieties.AppellHumbert.ComplexFibres
import Motives.AbelianVarieties.ClassicalResults.ModuliSpaces.SiegelFamily.ThetaBasis
import Motives.AbelianVarieties.ClassicalResults.ModuliSpaces.SiegelFamily.ThetaSeriesConvergence
import Motives.AbelianVarieties.ClassicalResults.ModuliSpaces.SiegelFamily.PeriodMatrix
import Motives.AbelianVarieties.ClassicalResults.ModuliSpaces.VersalFamilies.Main

noncomputable section
namespace AbelianMotives.ClassicalResults₂.Cv.Main

theorem cited : CitedThetaStatements :=
  have h : SiegelFamily.AppellHumbertInputs := ⟨AppellHumbert₂.osgood, AppellHumbert₂.log, AppellHumbert₂.liouville, AppellHumbert₂.semi, AppellHumbert₂.symplectic, AppellHumbert₂.fourier, AppellHumbert₂.stCount⟩
  ⟨h, AppellHumbert₂.isTheta, SiegelFamily.series h, SiegelFamily.basis h (SiegelFamily.series h), SiegelFamily.period⟩

theorem kBase : LevelThreeProductsGenerateLevelSix := kBase_of cited kProduct_of
theorem canonicalToClassicalTheta_holds : CanonicalToClassicalTheta := canonicalToClassicalTheta_of_citedThetaStatements cited
theorem kNormal : KNormal := kNormal_of kBase (kSum_of cited kProduct_of) canonicalToClassicalTheta_holds
theorem kImmersion : KImmersion := kImmersion_of cited kNormal

variable {R : Type} [CommRing R] {n g : ℕ} {M : Pre R n} {ℓ : ℕ} [Fact ℓ.Prime]

section
variable (hM : M.IsModel g)
include hM

theorem smooth : RepSmooth M := repSmooth_of hM (repBasic_of hM)
theorem finite : PencilFinite M g := pencilFinite_of hM lNull_of (repBasic_of hM)
theorem etale : PencilEtale M g := pencilEtale_of hM lJacobi_of (repBasic_of hM) (smooth hM)
theorem expand : PencilExpand M g := pencilExpand_of (etale hM)
theorem domain : CurveDomain M g := curveDomain_of hM lConn_of lSmoothDomain_of (repBasic_of hM) (smooth hM) (finite hM)
  (etale hM) (hasExpansions_of hM lNakayama_of (repBasic_of hM) (finite hM) (etale hM) (expand hM))
theorem level : RealLevel M g ℓ := realLevel_of hM (repBasic_of hM) (etale hM) (domain hM)
theorem model : RealModel M g ℓ := realModel_of lValuation_of (lExpansionPrinciple_of lValuation_of) hM (repBasic_of hM)
  (finite hM) (etale hM) (expand hM) (domain hM) (level hM)
theorem forms : MulForms M g := mulForms_of hM AppellHumbert₂.liouville kNormal (kDim_of cited canonicalToClassicalTheta_holds) lCramer_of
  (mulSystem_of hM (repBasic_of hM) (smooth hM) (finite hM) (expand hM))

end

theorem shrink : LShrink ℓ := lShrink_of ℓ lBase_of
  (fun _ _ _ _ _ hM => bertini_of hM (lAffineBertini_of lGenericSmooth_of) (repBasic_of hM) (smooth hM))
  (fun _ _ _ _ _ hM => pencilOpen_of hM lNull_of (smooth hM))
  (fun _ _ _ _ _ hM => pencilCount_of hM (repBasic_of hM) (finite hM) (etale hM))
  fun _ _ _ _ _ hM => hasDoubling_of hM lNull_of (forms hM)

theorem patch : LPatch ℓ := lPatch_of (fun _ _ _ _ _ hM => hasDelta_of hM)
  (fun _ _ _ _ _ hM => hasParameter_of hM (hasDelta_of hM)) (fun _ _ _ _ _ hM => hasRelations_of hM lNull_of)
  (fun _ _ _ _ _ hM => hasReal_of hM (repBasic_of hM) (expand hM) (hasLim_of hM (repBasic_of hM)))
  (fun _ _ _ _ _ hM => realGeneric_of hM (repBasic_of hM) (domain hM)
    (curveRank_of hM lNakayama_of (repBasic_of hM) (finite hM) (etale hM)) (level hM))
  (fun _ _ _ _ _ hM => realReduces_of hM lValuation_of (repBasic_of hM) (finite hM) (etale hM) (expand hM) (model hM))
  (fun _ _ _ _ _ hM => realCongruent_of hM lValuation_of (repBasic_of hM) (expand hM) (model hM))
  (fun _ _ _ _ _ hM => realAnalytic_of hM (repBasic_of hM) (level hM) (hasInverse_of hM AppellHumbert₂.osgood kImmersion)
    (differential_of hM AppellHumbert₂.osgood kNormal kImmersion)
    (algebraic_of hM AppellHumbert₂.isTheta kNormal (repBasic_of hM) (finite hM) (domain hM) (level hM)))
  fun _ _ _ _ _ hM => forms hM

theorem link : UniversalFamilyGlobalModel ℓ := wLink_of (wSegre_of VersalFamily.coords) (wCuts_of VersalFamily.coords) wModel_of (kSegre_of cited kBase canonicalToClassicalTheta_holds)
  AppellHumbert₂.theta_lift VersalFamily.coords VersalFamily.abelianScheme_fibre_properties VersalFamily.type_holds VersalFamily.on (VersalFamily.lift ℓ)

end AbelianMotives.ClassicalResults₂.Cv.Main

namespace AbelianMotives.ClassicalResults₂.Cv

theorem curvesHead (ℓ : ℕ) [Fact ℓ.Prime] : CurvesHead ℓ := curvesHead_of Main.link Main.shrink Main.patch

theorem witness_hasCurves' {ℓ : ℕ} [Fact ℓ.Prime] (W : VersalFamily.Witness ℓ 3) {g : ℕ} (hg : 0 < g) : Curves.HasCurves' (W.family g) :=
  curvesHead ℓ g _ _ _ (W.D g) hg W.sign

end AbelianMotives.ClassicalResults₂.Cv
