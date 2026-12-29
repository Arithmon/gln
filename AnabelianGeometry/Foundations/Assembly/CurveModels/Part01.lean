import Mathlib
import AnabelianGeometry.Foundations.Statements.CurveModels.Part08
import AnabelianGeometry.Foundations.CurvesGoodReduction.CurveStatements.TorsionCount
import AnabelianGeometry.Foundations.LinearAlgebra.EigenspaceIntertwiners.Main
import AnabelianGeometry.Foundations.Valuations.GaussProlongation.Main
import AnabelianGeometry.Foundations.Valuations.SupremumNorm.IntegralityCriterion
import AnabelianGeometry.Foundations.Valuations.Defectless.PoleBound
import AnabelianGeometry.Foundations.Valuations.Defectless.Main
import AnabelianGeometry.Foundations.Curves.IntegralModelBasis.Main
import AnabelianGeometry.Foundations.Curves.SpecialFibre.Main
import AnabelianGeometry.Foundations.Curves.SpecialFibreConductor.Main
import AnabelianGeometry.Foundations.Curves.RegularFunctions.Main
import AnabelianGeometry.Foundations.Valuations.GaussPointsOfDiscs.Main
import AnabelianGeometry.Foundations.Curves.ChartChange.Part02
import AnabelianGeometry.Foundations.Valuations.GaussPointRestriction.Main
import AnabelianGeometry.Foundations.Curves.MovingDivisors.FixedPlaces
import AnabelianGeometry.Foundations.Curves.ResidueDiscCount.Main
import AnabelianGeometry.Foundations.Curves.MovingDivisors.Main
import AnabelianGeometry.Foundations.Curves.ChartApproximation.Main
import AnabelianGeometry.Foundations.RigidGeometry.LaurentSeries.Constants
import AnabelianGeometry.Foundations.RigidGeometry.LaurentSeries.CoefficientMap
import AnabelianGeometry.Foundations.RigidGeometry.SeriesSplitting.Existence
import AnabelianGeometry.Foundations.RigidGeometry.SeriesSplitting.Main
import AnabelianGeometry.Foundations.RigidGeometry.LogarithmResidue.Main
import AnabelianGeometry.Foundations.RigidGeometry.OneUnitClasses.NormalFormUniqueness
import AnabelianGeometry.Foundations.RigidGeometry.OneUnitClasses.CompatibleSystemsLimit
import AnabelianGeometry.Foundations.Analysis.PadicLogarithm.Main
import AnabelianGeometry.Foundations.RigidGeometry.OneUnitClasses.Linearity
import AnabelianGeometry.Foundations.RigidGeometry.PolarParts.Main
import AnabelianGeometry.Foundations.RigidGeometry.CoefficientLifting.Main
import AnabelianGeometry.Foundations.EllipticCurves.LegendreExpansion.Main
namespace PadicSections.G.LocalCurveModels
theorem LtJ_A_of
    (hSd_Ax : PadicSections.G.SectionDatumSenTheory.AxLemma₄) :
    PadicSections.G.LocalCurveModels.LA ∧
    PadicSections.G.LocalCurveModels.M0 ∧
    PadicSections.G.LocalCurveModels.SupNormIntegralityCriterion ∧
    PadicSections.G.LocalCurveModels.RiemannRochSpaceCountBound ∧
    PadicSections.G.LocalCurveModels.NoDefect₂ ∧
    PadicSections.G.LocalCurveModels.M1 ∧
    PadicSections.G.LocalCurveModels.M2 ∧
    PadicSections.G.LocalCurveModels.M3 ∧
    PadicSections.G.LocalCurveModels.M4 ∧
    PadicSections.G.LocalCurveModels.M5 ∧
    PadicSections.G.LocalCurveModels.M6 ∧
    PadicSections.G.LocalCurveModels.M7 ∧
    PadicSections.G.LocalCurveModels.M9 ∧
    PadicSections.G.LocalCurveModels.ModelConstantsStatement ∧
    PadicSections.G.LocalCurveModels.M8 ∧
    PadicSections.G.LocalCurveModels.M3x ∧
    PadicSections.G.LocalCurveModels.L0 ∧
    PadicSections.G.LocalCurveModels.L1 ∧
    PadicSections.G.LocalCurveModels.L2 ∧
    PadicSections.G.LocalCurveModels.L3 ∧
    PadicSections.G.LocalCurveModels.R1 ∧
    PadicSections.G.LocalCurveModels.N1 ∧
    PadicSections.G.LocalCurveModels.N2 ∧
    PadicSections.G.LocalCurveModels.N3 ∧
    PadicSections.G.LocalCurveModels.N4 ∧
    PadicSections.G.LocalCurveModels.W1 ∧
    PadicSections.G.LocalCurveModels.W2 ∧
    PadicSections.G.LocalCurveModels.G0 := by
  have hLA : PadicSections.G.LocalCurveModels.LA := PadicSections.G.LocalCurveModels.eigenspaceIntertwinerStatement_holds
  have hM0 : PadicSections.G.LocalCurveModels.M0 := PadicSections.G.LocalCurveModels.gaussProlongation_of_ax hSd_Ax
  have hLtL_NE_b : PadicSections.G.LocalCurveModels.SupNormIntegralityCriterion := PadicSections.G.LocalCurveModels.supNormIntegralityCriterion_holds hM0
  have hLtL_NE_d : PadicSections.G.LocalCurveModels.RiemannRochSpaceCountBound := PadicSections.G.LocalCurveModels.monomialSpan_dimensionBound_holds hM0
  have hND : PadicSections.G.LocalCurveModels.NoDefect₂ := PadicSections.G.LocalCurveModels.noDefect_of_boundedness_of_dimensionBound hM0 hLtL_NE_b hLtL_NE_d
  have hM1 : PadicSections.G.LocalCurveModels.M1 := PadicSections.G.LocalCurveModels.integralModelBasis_of_noDefect hM0 hND
  have hM2 : PadicSections.G.LocalCurveModels.M2 := PadicSections.G.LocalCurveModels.specialFibre_of_integralModelBasis hM1
  have hM3 : PadicSections.G.LocalCurveModels.M3 := PadicSections.G.LocalCurveModels.specialFibreConductor_of_noDefect hND hM1
  have hM4 : PadicSections.G.LocalCurveModels.M4 := PadicSections.G.LocalCurveModels.regularFunctions_of_specialFibre hM2
  have hM5 : PadicSections.G.LocalCurveModels.M5 := PadicSections.G.LocalCurveModels.gaussPointsOfDiscs_holds
  have hM6 : PadicSections.G.LocalCurveModels.M6 := PadicSections.G.LocalCurveModels.chartChange_holds
  have hM7 : PadicSections.G.LocalCurveModels.M7 := PadicSections.G.LocalCurveModels.gaussPointRestriction_holds hM1 hM2 hM3
  have hM9 : PadicSections.G.LocalCurveModels.M9 := PadicSections.G.LocalCurveModels.fixedPlaces_holds hM3
  have hCn : PadicSections.G.LocalCurveModels.ModelConstantsStatement := PadicSections.G.LocalCurveModels.residueDiscCount_of_parts hM0 hM1 hM2 hM3 hND
  have hM8 : PadicSections.G.LocalCurveModels.M8 := PadicSections.G.LocalCurveModels.movingDivisors_holds hM1 hM2 hM3 hM6 hCn
  have hM3x : PadicSections.G.LocalCurveModels.M3x := PadicSections.G.LocalCurveModels.chartApproximation_of_noDefect hM0 hND hM1 hM2
  have hL0 : PadicSections.G.LocalCurveModels.L0 := PadicSections.G.LocalCurveModels.L0_holds
  have hL1 : PadicSections.G.LocalCurveModels.L1 := PadicSections.G.LocalCurveModels.L1_holds
  have hL2 : PadicSections.G.LocalCurveModels.L2 := PadicSections.G.LocalCurveModels.L2_of hL1
  have hL3 : PadicSections.G.LocalCurveModels.L3 := PadicSections.G.LocalCurveModels.L3_of hL1
  have hR1 : PadicSections.G.LocalCurveModels.R1 := PadicSections.G.LocalCurveModels.LtL_R1_of hL1
  have hN1 : PadicSections.G.LocalCurveModels.N1 := PadicSections.G.LocalCurveModels.oneUnitNormalForm_holds
  have hN2 : PadicSections.G.LocalCurveModels.N2 := PadicSections.G.LocalCurveModels.compatibleSystemsLimit_holds
  have hN3 : PadicSections.G.LocalCurveModels.N3 := PadicSections.G.LocalCurveModels.padicLogarithm_of_oneUnitNormalForm hN1
  have hN4 : PadicSections.G.LocalCurveModels.N4 := PadicSections.G.LocalCurveModels.compatibleSeqPadicLinearity_holds hN1 hN2
  have hW1 : PadicSections.G.LocalCurveModels.W1 := PadicSections.G.LocalCurveModels.LtL_W1_C_holds
  have hW2 : PadicSections.G.LocalCurveModels.W2 := PadicSections.G.LocalCurveModels.LtL_W2_holds hN1 hN2
  have hG0 : PadicSections.G.LocalCurveModels.G0 := PadicSections.G.LocalCurveModels.G0_holds
  exact ⟨hLA, hM0, hLtL_NE_b, hLtL_NE_d, hND, hM1, hM2, hM3, hM4, hM5, hM6, hM7, hM9, hCn, hM8, hM3x, hL0, hL1, hL2, hL3, hR1, hN1, hN2, hN3, hN4, hW1, hW2, hG0⟩
end PadicSections.G.LocalCurveModels
