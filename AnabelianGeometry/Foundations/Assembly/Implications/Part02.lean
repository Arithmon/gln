import AnabelianGeometry.Foundations.Curves.PicardDivisibility.Main
import AnabelianGeometry.Foundations.Curves.ThetaSymmetry.Main
import AnabelianGeometry.Foundations.Curves.GeneralPoints.Main
import AnabelianGeometry.Foundations.Curves.ConstantReduction.Main03
import AnabelianGeometry.Foundations.Curves.ConstantFieldDescent.Main
import AnabelianGeometry.Foundations.Curves.AutomorphismAction.BaseExtension
import AnabelianGeometry.Foundations.Curves.DeterminantalTheta.Uniqueness
import AnabelianGeometry.Foundations.Curves.PolarDivisors.Main
import AnabelianGeometry.Foundations.AbelianVarieties.ThetaSectionsFinite.Main
import AnabelianGeometry.Foundations.Curves.ThetaCharacteristic.Main
import AnabelianGeometry.Foundations.Curves.ThetaQuasiPeriodicity.Main
import AnabelianGeometry.Foundations.Curves.MovingMultiples.Main
import AnabelianGeometry.Foundations.Curves.PlaceSpecialization.Extension
import AnabelianGeometry.Foundations.AbelianVarieties.JacobianConstruction.Main
import AnabelianGeometry.Foundations.AbelianVarieties.ThetaLevelOne.Main
import AnabelianGeometry.Foundations.Curves.RationalPlaces.LocalRingMain
import AnabelianGeometry.Foundations.Curves.CoefficientDeterminant.Rationality
import AnabelianGeometry.Foundations.Curves.GeneralPoints.Avoidance
import AnabelianGeometry.Foundations.Curves.DeterminantSymmetry.Main
import AnabelianGeometry.Foundations.Curves.Frames.GaloisEquivariance
import AnabelianGeometry.Foundations.Curves.Correspondences.DivisorDegree
import AnabelianGeometry.Foundations.Curves.Frames.ChangeOfFrame
import AnabelianGeometry.Foundations.Curves.PlaceSpecialization.RelativeMain
import AnabelianGeometry.Foundations.Curves.PlaceSpecialization.Main
import AnabelianGeometry.Foundations.Curves.CoordinateReduction.Main
import AnabelianGeometry.Foundations.Curves.DeterminantalTheta.Main
import AnabelianGeometry.Foundations.Curves.LeadingCoefficient.Main
import AnabelianGeometry.Foundations.FieldTheory.AutomorphismExtension.Main02
import AnabelianGeometry.Foundations.Assembly.Hypotheses.Conjunction

theorem PadicSections.G.AssembledImplicationsSecond.holds : PadicSections.G.HypothesisConjunction.TheoremConjunctionThird :=
  ⟨PadicSections.G.ThetaVarieties.curveWithFormSecondStatement_of_rationalSpan,
    PadicSections.G.ThetaVarieties.j9_holds,
    PadicSections.G.ThetaVarieties.placeDivisorSixthStatement_of_genericValues,
    PadicSections.G.ThetaVarieties.functionFieldBaseExtension_holds,
    PadicSections.G.ThetaVarieties.placeDivisorNinthStatement_holds,
    PadicSections.G.ThetaVarieties.ev_of,
    PadicSections.G.ThetaVarieties.jacobianTenthClause_of_placeDivisorStatements,
    PadicSections.G.ThetaVarieties.jacobianThirteenthClause_of,
    PadicSections.G.ThetaVarieties.j2_of,
    PadicSections.G.ThetaVarieties.thetaSymmetry_of,
    PadicSections.G.ThetaVarieties.frameGaloisEquivariance_of,
    PadicSections.G.ThetaVarieties.relativePlaceSpecialization_of,
    PadicSections.G.ThetaVarieties.placeSpecialization_of,
    PadicSections.G.ThetaVarieties.jacOf_of,
    PadicSections.G.ThetaVarieties.curveWithFormFirstStatement_of,
    PadicSections.G.ThetaVarieties.placeDivisorSeventhStatement_holds,
    PadicSections.G.ThetaVarieties.rationalPointOfUniformizer_of,
    PadicSections.G.ThetaVarieties.exists_thetaCharacteristic_of_divisible,
    PadicSections.G.ThetaVarieties.placeDivisorFourthStatement_holds,
    PadicSections.G.ThetaVarieties.placeDivisorFourteenthStatement_of,
    PadicSections.G.ThetaVarieties.placeDivisorEighthStatement_of,
    PadicSections.G.ThetaVarieties.placeDivisorTenthStatement_holds,
    PadicSections.G.ThetaVarieties.placeDivisorEleventhStatement_of,
    PadicSections.G.ZarhinThetaJacobians.functionFieldBecomesCurve_of_descent,
    PadicSections.G.FunctionFieldLFunctionRoots₂.picZeroDivisibleReduction_holds,
    PadicSections.G.FunctionFieldLFunctionRoots₂.constantReduction_holds,
    PadicSections.G.ZarhinThetaJacobians.polar_divisors_on_curves,
    PadicSections.G.ZarhinThetaJacobians.cg_of⟩
