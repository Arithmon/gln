import Mathlib
import AnabelianGeometry.Foundations.Ordinarity.TraceFormula.Main
import AnabelianGeometry.Foundations.Ordinarity.TraceFormula.AssemblyWithUniformizers
import AnabelianGeometry.Foundations.Ordinarity.TraceFormula.DivisorStatements
import AnabelianGeometry.Foundations.Ordinarity.Characters.Assembly
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.CartierCeiling
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.ClassInvariance
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.CoefficientEquality
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.DataExistence
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.Determinant
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.Dimension
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.EvaluationMultiplicative
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.SectionOperators
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.Linearity
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.Recurrence
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.NewtonIdentities
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.FrobeniusCartier
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.FrobeniusOnForms
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.FrobeniusOnSections
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.FrobeniusInverseCharacter
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.FrobeniusInverse
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.PowerDivisor
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.PowerOperator
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.PowerFrobenius
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.PowerValues
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.CartierIterate
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.PushforwardPower
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.Restriction
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.RestrictionTrace
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.Surjectivity
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.TraceVanishing
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.TraceFirstPower
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.TracePowers
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.TraceStability
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.TraceLinearity
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.TraceUnit
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.ValueNonzero
import AnabelianGeometry.Foundations.Ordinarity.TraceLemmas.NonPrincipalVanishing

universe u

namespace PadicSections
namespace O
open PadicSections.B

theorem eigenclassTraceFormula_of_characterProperties (q : ℕ) (hCart : CartierFacts.{u} q) (hRR : RiemannRochForForms.{u} q) (hFin : FrobeniusPowFixedPlacesFinite.{u} q)
    (hDeg1 : PlacesDegreeOne.{u} q) (hConst : UnitFunctionIsConstant.{u} q) (hPD : PrincipalDivisorDegreeZero₅.{u} q)
    (hMove : MovingLemma.{u} q) (hNull : RegularFunctionsNullstellensatz.{u} q) (hSep : RegularFunctionsSeparatePlaces₂.{u} q)
    (hDivEx : PadicSections.Z.ExistsPrincipalDivisor.{u} q) (hGF : FrobeniusFixedClassesFinite.{u} q) (hcC : CharSumEqEffectiveDivisorSum.{u} q)
    (hMq : CharSumNsmulCharEqPow.{u} q) (hMn : CharSumNegEqUnitMul.{u} q) : EigenclassTraceFormula.{u} q := by
  have hDim : FormSectionsDimNonprincipal.{u} q := fun k F _ _ _ _ _ hq hk hF g hg hg2 hgq m =>
    differentialSpaceDimOfHasDiv_holds q k F hq hk hF g hg hg2 hgq m hDivEx
  have hW1 : SimplePoleSectionsSum.{u} q := simplePoleSectionsSum_holds q
  have hTUnit : FrobeniusDifferencesUnitIdeal.{u} q := frobeniusDifferencesUnitIdeal_holds q
  have hTrOneB := traceFormulaFirstPowerOfStages_holds q hCart hRR hDeg1 hPD hNull hSep (differentialSpace_operations_hold q) (twistedCartierLinear_holds q)
    (twistedCartierPoleBound_holds q) (twistedTraceStableOfHyp_holds q) (twistedTraceInvariantOfHyp_holds q) (twistedTraceLinearOfHyp_holds q) hTUnit (twistedCartierResidue_holds q) hW1
    traceOfLineQuotient_holds
  have hTrPowB := traceFormulaPowersOfStages_holds q hCart hFin hPD (exists_autActionOnForms q) (aut_commutes_cartier q) hTrOneB
    (twistedCartierLinear_holds q) (twistedCartierPoleBound_holds q) (formActionPow_holds q) (placeActionPow_holds q) (twistedCartierPowOfComm_holds q)
    (powFunctionDivisor_holds q) (iteratedValueEqOrbitSumValue_holds q)
  have hyp129 := determinantEqCharSumOfStages_holds q hCart hRR hFin hDeg1 hConst hPD newtonIdentitiesDet_holds eulerProductRecursion_holds hTrPowB
    hDim (charSumEqDivisorValueSum_holds q) (divisorEvalMul_holds q) (placeValueNeZeroOffDivisor_holds q)
  exact eigenclassTraceFormula_of_charSum hCart hRR hFin hDeg1 hConst hPD hMove (exists_autActionOnForms q) (frobeniusDatumExistsOfPrincipalDegree_holds q)
    (twistedCartierPoleBound_holds q) (twistedCartierLinear_holds q) (twistedActionSurjective_holds q) (cartierInjectiveClassInvariant_holds q) hDim hyp129
    (charSumFrobeniusInvPow_holds q) hGF hcC hMq hMn

end O
end PadicSections
