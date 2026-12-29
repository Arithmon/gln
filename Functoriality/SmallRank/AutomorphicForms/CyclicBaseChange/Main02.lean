import Functoriality.SmallRank.LFunctions.ConverseTheorem.Main
import Functoriality.SmallRank.FieldTheory.SolubleExtensions.CyclicTowers
import Functoriality.SmallRank.AutomorphicForms.CyclicBaseChange.Temperedness
import Functoriality.SmallRank.AutomorphicForms.CyclicBaseChange.InfinitesimalCharacters
import Functoriality.SmallRank.AutomorphicForms.CyclicBaseChange.LiftingTwists
import Functoriality.SmallRank.AutomorphicForms.AutomorphicInduction.LocalIdentities02
import Functoriality.SmallRank.AutomorphicForms.AutomorphicInduction.ArchimedeanTotallyComplex
import Functoriality.SmallRank.AutomorphicForms.CyclicBaseChange.SupportExponents
import Functoriality.SmallRank.AutomorphicForms.CyclicBaseChange.MonomialFactors
import Functoriality.SmallRank.AutomorphicForms.CyclicBaseChange.ArchimedeanTotallyComplex
import Functoriality.SmallRank.AutomorphicForms.CyclicBaseChange.WeakBaseChange
import Functoriality.SmallRank.AutomorphicForms.CyclicBaseChange.RankinSelbergExponents
import Functoriality.SmallRank.AutomorphicForms.CyclicBaseChange.CharacterOverBaseField
import Functoriality.SmallRank.AutomorphicForms.AutomorphicInduction.ArchimedeanMixedSignature
import Functoriality.SmallRank.AutomorphicForms.CyclicBaseChange.ArchimedeanMixedSignature
import Functoriality.SmallRank.AutomorphicForms.InfinitesimalBaseChange.AnySignature
import Functoriality.SmallRank.TraceFormula.QuadraticBaseChange.Main
import Functoriality.SmallRank.RealGroups.ArchimedeanWhittaker.Defs
import Functoriality.SmallRank.AutomorphicForms.Temperedness.IsobaricTensorProducts
import Functoriality.SmallRank.LFunctions.Asai.Main
import Functoriality.SmallRank.AutomorphicForms.TotallyRealFunctoriality.SegmentParameters
namespace UnitaryConverseTheorem.SolubleBaseChangeInduction
variable (I : AutomorphicTensorProduct.In) (hx : TotallyRealFunctoriality.MbX) (hB : ArchimedeanWhittakerTheory.R.BlockParameterFunctionalEquation) (hC : ArchimedeanWhittakerTheory.R.ComplexArchimedeanFactorCodiscrete)
include I hx hB hC
theorem inf' : WeakBaseChangeInfinitesimalCharacter := infinitesimalCharacter_prime_cyclic ArchimedeanWhittakerTheory.HeckeCharacterDensity.heckeInfinityTypeDensity_holds (UnitaryWhittaker.infinitesimalCharacter_baseChange_totallyComplex hx)
theorem up' : UPo := upOperator (UnitaryWhittaker.M.quadratic_baseChange_totallyComplex BaseChangeAndInduction.Main.isobaricStrongMultiplicityOne_holds₂ BaseChangeAndInduction.Main.poleX BaseChangeAndInduction.Main.glob BaseChangeAndInduction.Main.exponentBounds_holds)
theorem ai' : AIo := automorphicInduction_primeDegree (converse_theorem_cogdell_piatetskiShapiro SimpleTraceFormula.simpleSupercuspidal_types I) (up' I hx hB hC) locO monomial_local_factors irrO (archOc hx hC (inf' I hx hB hC)) 
  (archOm hx hB (UnitaryWhittaker.infinitesimalCharacter_baseChange_totallyComplex hx))
theorem bc' : BaseChangeOfAutomorphicInduction := bco I (converse_theorem_cogdell_piatetskiShapiro SimpleTraceFormula.simpleSupercuspidal_types I) monoB irrB (archBc hx hC (inf' I hx hB hC)) (archBm hx hC ArchimedeanWhittakerTheory.HeckeCharacterDensity.heckeInfinityTypeDensity_holds)
theorem core' {r : ℕ} (t1 : AutomorphicTensorProduct.T1) (hd : TensorProductLocalParameters.Del r) (tf : TensorProductLocalParameters.T4f) (ti : TensorProductLocalParameters.T4i) : Core :=
  core fieldX tpInf (inf' I hx hB hC) (temperedCyclicDescent_of_temperedIffHalfIntegral (up' I hx hB hC) (inf' I hx hB hC) tpInf) (temperedFromInduction_of_halfIntegral hd ti tpInf) (ai' I hx hB hC)
    (bc' I hx hB hC) locEx (del109 I AutomorphicTensorProduct.fl (CMBaseChange.isobaric_tensor_product_nonunitary I (CMBaseChange.t1n I t1)) (anK I AutomorphicTensorProduct.fl (CMBaseChange.t1n I t1) CMBaseChange.asH) exists_finite_order_character_separated_conjugates) tf ti
theorem c3b_all {r : ℕ} (S : AutomorphicRepresentationsGL.SupercuspidalCorrespondenceExists) (t1 : AutomorphicTensorProduct.T1) (hd : TensorProductLocalParameters.Del r) (tf : TensorProductLocalParameters.T4f) (ti : TensorProductLocalParameters.T4i) : TotallyRealAndCMFunctoriality.SolubleExtensionFieldCase :=
  c3b S (TotallyRealFunctoriality.smf I) tpInf (core' I hx hB hC t1 hd tf ti)
end UnitaryConverseTheorem.SolubleBaseChangeInduction
