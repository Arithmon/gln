import AnabelianGeometry.Foundations.AbelianVarieties.GeneratingCurves.Main
import AnabelianGeometry.Foundations.Curves.ConstantReduction.Main04
import AnabelianGeometry.Foundations.Curves.ClassRepresentatives.GenericMain
import AnabelianGeometry.Foundations.Curves.TorsionReduction.Main
import AnabelianGeometry.Foundations.Curves.DeterminantalTheta.Rationality
import AnabelianGeometry.Foundations.Curves.DivisorClassField.Main
import AnabelianGeometry.Foundations.Curves.RationalDivisors.Subgroup
import AnabelianGeometry.Foundations.Curves.GenericTuples.Main
import AnabelianGeometry.Foundations.Curves.ClassRepresentatives.EffectiveRationality
import AnabelianGeometry.Foundations.Curves.RationalSpan.Main
import AnabelianGeometry.Foundations.Curves.GeneralPoints.Connectedness
import AnabelianGeometry.Foundations.Curves.Frames.Main
import AnabelianGeometry.Foundations.Curves.DivisorClassLevel.Part04
import AnabelianGeometry.Foundations.Curves.DivisorClassLevel.Part01
import AnabelianGeometry.Foundations.Curves.ConstantFieldDescent.Assembly
import AnabelianGeometry.Foundations.Curves.PolarDivisors.PullbackExistence
import AnabelianGeometry.Foundations.Curves.BaseChange.Main
import AnabelianGeometry.Foundations.Curves.ThetaSpecialization.JacobianMain
import AnabelianGeometry.Foundations.Curves.RationalPlaces.Values
import AnabelianGeometry.Foundations.Curves.RationalModel.Main
import AnabelianGeometry.Foundations.Curves.GenericTuples.GenericDimension
import AnabelianGeometry.Foundations.Curves.GenericValues.Main
import AnabelianGeometry.Foundations.Curves.CoefficientDeterminant.Main
import AnabelianGeometry.Foundations.Curves.LaurentExpansion.Main
import AnabelianGeometry.Foundations.Valuations.PlaceExtension.Main
import AnabelianGeometry.Foundations.Algebra.QuadraticFunctions.Vanishing
import AnabelianGeometry.Foundations.Assembly.Hypotheses.Conjunction

theorem PadicSections.G.AssembledImplicationsFirst.holds : PadicSections.G.HypothesisConjunction.TheoremConjunctionSecond :=
  ⟨PadicSections.G.ThetaVarieties.laurentExpansion_Cf_holds,
    PadicSections.G.ThetaVarieties.j0_of,
    PadicSections.G.ThetaVarieties.Jp_of_Cf,
    PadicSections.G.ThetaVarieties.jR_holds,
    PadicSections.G.ThetaVarieties.cnn_of,
    PadicSections.G.ThetaVarieties.fr_of,
    PadicSections.G.ThetaVarieties.gn_holds₃,
    PadicSections.G.ThetaVarieties.genericValuesStatement_holds,
    PadicSections.G.ThetaVarieties.jacobianTwelfthClause_of_placeDivisorStatements,
    PadicSections.G.ThetaVarieties.divisorClassField_of,
    PadicSections.G.ThetaVarieties.genericDimension_of,
    PadicSections.G.ThetaVarieties.genericTuples_of,
    PadicSections.G.ThetaVarieties.jacobianThetaSpecialization_of,
    PadicSections.G.ThetaVarieties.placeDivisorTwelfthStatement_of,
    PadicSections.G.ThetaVarieties.placeDivisorFifteenthStatement_of,
    PadicSections.G.ThetaVarieties.determinantalThetaRationality_of,
    PadicSections.G.ThetaVarieties.placeDivisorSecondStatement_holds,
    PadicSections.G.ThetaVarieties.placeDivisorFifthStatement_of,
    PadicSections.G.ThetaVarieties.quadraticProductRelation_holds,
    PadicSections.G.ThetaVarieties.ringHomExtendsToSpecialization_holds,
    PadicSections.G.Assembly₄.constant_field_descent_of,
    PadicSections.G.FunctionFieldLFunctionRoots₂.functionFieldBaseChange_holds,
    PadicSections.G.FunctionFieldLFunctionRoots₂.divisorClassLevelImplication_holds,
    PadicSections.G.FunctionFieldLFunctionRoots₂.divisorClassLevel_lifting_holds,
    PadicSections.G.JacobianGenerationAssembly.generating_curves_of,
    PadicSections.G.ZarhinThetaJacobians.exists_divisor_pullback⟩
