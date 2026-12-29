import ArtinConjecture.GaloisFields.Statements.FamilyAssembly.FirstCompositionValuations
import ArtinConjecture.GaloisFields.Families.ClassicalPointTrace.AssemblyStatement
import ArtinConjecture.GaloisFields.Families.GenericTrace.ReadingsExtensionStatement
import ArtinConjecture.GaloisFields.Families.GenericTrace.ReadingsDefs
import ArtinConjecture.GaloisFields.Families.ClassicalPointTrace.Statements
import ArtinConjecture.GaloisFields.Families.GenericTrace.TraceStatements
import ArtinConjecture.GaloisFields.Families.CentralCharacterAvatars.LimitStatements
import ArtinConjecture.GaloisFields.Families.CentralCharacterAvatars.FiniteOrderStatements
import ArtinConjecture.GaloisFields.Families.CentralCharacterAvatars.PolarizationAssemblyStatement
import ArtinConjecture.GaloisFields.Families.CentralCharacterAvatars.PolarizationStatements
import ArtinConjecture.GaloisFields.Families.FamilyBaseChange.Statements
import ArtinConjecture.GaloisFields.Families.DihedralFamily.PointStatement
import ArtinConjecture.GaloisFields.Families.DihedralFamily.Statement
import ArtinConjecture.GaloisFields.Families.ArithmeticPoints.Statement
import ArtinConjecture.GaloisFields.Families.AxisValues.CoreStatements
import ArtinConjecture.GaloisFields.Families.AxisValues.ShapeStatements
import ArtinConjecture.GaloisFields.Families.ArithmeticCharacters.Statement
import ArtinConjecture.GaloisFields.ClassFieldTheory.AlgebraicHeckeCharacters.Statement
import ArtinConjecture.GaloisFields.ClassFieldTheory.AlgebraicHeckeCharacters.ValueStatement
import ArtinConjecture.GaloisFields.Families.AxisFrobenius.FrobeniusPowerStatements
import ArtinConjecture.GaloisFields.Families.AxisFrobenius.Statements
import ArtinConjecture.GaloisFields.Families.ArithmeticCharacters.SmallPrimeStatement
import ArtinConjecture.GaloisFields.GaloisRepresentations.InducedDeterminant.Statement
import ArtinConjecture.GaloisFields.ClassFieldTheory.CharacterFromUnits.Statements
import ArtinConjecture.GaloisFields.GaloisRepresentations.InducedCharacter.Statement
import ArtinConjecture.GaloisFields.GaloisRepresentations.LocalGlobalCompatibility.HeckeStatement
import ArtinConjecture.GaloisFields.GaloisRepresentations.LocalInduction.Statement
import ArtinConjecture.GaloisFields.LocalFields.WeilGroupEmbeddings.Statement
import ArtinConjecture.GaloisFields.LocalFields.WeilGroupEmbeddings.PlaceStatement
import ArtinConjecture.GaloisFields.Families.AxisWeight.Statements
import ArtinConjecture.GaloisFields.Families.AxisConstruction.Statements
import ArtinConjecture.GaloisFields.GaloisRepresentations.AxisChebotarev.Statements
import ArtinConjecture.GaloisFields.Families.AxisTower.Statements
import ArtinConjecture.GaloisFields.Families.DescentComponent.AbstractStatement
import ArtinConjecture.GaloisFields.Families.DescentComponent.Statement
import ArtinConjecture.GaloisFields.Families.DescentComponent.HenselLiftStatement
import ArtinConjecture.GaloisFields.Families.DescentComponent.LimitStatement
import ArtinConjecture.GaloisFields.ClassFieldTheory.ArtinReciprocityRankOne.HeckeCharacterStatements
import ArtinConjecture.GaloisFields.Algebra.PowerSeriesNormality.ReducednessStatements
import ArtinConjecture.GaloisFields.Algebra.PowerSeriesNormality.HeightOneKernelStatements
import ArtinConjecture.GaloisFields.Algebra.PowerSeriesNormality.Statements
import ArtinConjecture.GaloisFields.Algebra.TwistedTrace.DerivationStatements
set_option autoImplicit false
noncomputable section
namespace ArtinGalois.Fam.FirstHypotheses
open ArtinGalois.Fam

def NormalityComposition : Prop := ArtinGalois.FA.PowerSeriesExtensionFlat → ArtinGalois.FA.ConductorOfFlat → ArtinGalois.FA.FaithfulReducedOfFlat → ArtinGalois.FA.CharPReducedOfFlat → ArtinGalois.FA.CoprimeKernelReducedOfFaithful →
  ArtinGalois.FA.HeightOneReducedOfCoprimeCase → ArtinGalois.FA.ValuativeOfFlatHeightOneReduced → ArtinGalois.FA.NormalityOfFaithfulReduced → ArtinGalois.FA.UnramifiedNormalityOfTensorNormal → ArtinGalois.FA.UnramifiedExtensionNormality ∧ ArtinGalois.FA.NormalDomainTensorNormal

def C_tr : Prop := F8_trace.N_join → F8_trace.ExistsLimitMapExtension → F8t_gen.GenericTraceOfCharZeroExtension → F8t_gen.UnobstructedFieldExtensionCharZero → F8t_gen.TraceAtFieldPoint → F8t_gen.P_Lift →
  F8t_gen.P_Desc → F8t_cl.ClassicalTraceOfFieldExtension → F8t_gen.UnobstructedFieldExtension → F8t_cl.ConvergentSequencesHensel → F8t_cl.BreveLevelCharacterProperties → F8t_cl.ChainRelationOfCohomologyAction → F8t_cl.CohomologyActionOfChainRelation → TraceRationalImplication

def C_2b : Prop := F8_cen.N_join → F8_cen.N_Frob → F8c_lim.N_join → AvatarFiniteOrderLimit.N_fin → AvatarFiniteOrderLimit.N_cong → AvatarFiniteOrderLimit.PAv →
  F8c_lim.AvatarsRamificationBound → F8_cen.Cheb → F8_cen.N_Units → N_F8_2b

def C_2c : Prop := F8_pol.PolarizationOfCentralAvatars → F8_pol.CenConj → F8_pol.CentralAvatarBaseChange → FamilyFirstComposition.PolarizationConclusion

def C_91 : Prop := F9_one.N_join → F9_one.AnchorBaseChangeIsAnchor → F9_one.ExistsBaseChangeFamily → F9_one.BaseChangeMapUnique → F9_one.HeckePolynomialRootPowers → FamilyBaseChangeImplication

def C_fam : Prop := HeckePolysInterpolate.DihedralFamilyExistenceReduction₂ → HeckePolysInterpolate.DihedralSplittingFieldDatum → HeckePolysInterpolate.FiniteDomainMapAndCompositum → HeckePointsOverArithmetic.N_join → HeckePointsOverArithmetic.FrobeniusInQuadraticExtension → HeckePointsOverArithmetic.HeckeRootProductIsDeterminant →
  HeckePointsOverArithmetic.PSingle → HeckePolysInterpolate.CoefficientRingExistsReduction → FamilyRationalityImplication → HeckePolysInterpolateImplication

def C_val : Prop := InertHeckePolyShape.FamilyValueOfAxisValues → BlockValuations.N_join → ArithmeticCharacterExtension.N_join → ArithmeticCharacterExtension.CharacterWithExponentExists → ArithmeticCharacterExtension.PEv →
  HeckeCoefficientField.N_join → GaloisReciprocityTransfer.CompositumCMStructure → HeckeCoefficientField.HeckeCharSatakeAlgebraicReduction → F8B_hk2.HeckeCharTrivialOfAlmostAll → F8B_hk2.CenParC → InducedDetHeckeCharacter.RankOneUnramifiedCompatibility →
  FrobeniusPowerValuation.ValuationOfRefinedFrobeniusPower → FrobeniusPowerValuation.FrobPow2 → HeckeFrobeniusValues.N_join → HeckeFrobeniusValues.SmallJ → HeckeFrobeniusValues.SmallVal →
  FrobeniusPowerValuation.PrimesApart → FrobeniusPowerValuation.OrdAt2 → FirstCompositionValuations.InertHeckeValuationImplication

def C_loc : Prop := DescentLocalParameters.N_join → HeckeWeakInduction.HeckeCharacterReduction → HeckeWeakInduction.SpectralNormLtOneExtension → HeckeWeakInduction.WeakInductionParameterReduction → HeckeWeakInduction.HeckeWeakInductionReduction →
  LocalInductionOfCharacter.N_join → LocalInductionOfCharacter.WGal → LocalInductionOfCharacter.PlacesAboveLocalDegrees → EmbeddingPlaces.N_join → EmbeddingPlaces.EmbPlace → EmbeddingPlaces.WDense →
  InductionLocalCompatibility.InducedLocalGlobalOffPReduction → InductionLocalCompatibility.UnrSplit → InductionLocalCompatibility.FrobInv → DescentLocalParameters.InducedLocalGlobalCompatAboveP →
  CharacterHodgeTateWeights.N_join → CharacterHodgeTateWeights.EtaSmall → CharacterHodgeTateWeights.ComplexConjInvertsXi → CharacterHodgeTateWeights.RotationMovesCorrectedWeights → FamilyLocalImplication

def C_101 : Prop := F10_one.N_join → F10_one.TrivialCharacterAtOrigin₂ → F10_one.Zeta → FamilyAxisImplication

def C_103 : Prop := F10_gal.N_join → F10_gal.TrSeq → F10_gal.Core → F10_three.N_join → F10_three.PChain →
  F10_three.PrimeDegreeBaseChangeStep → AxisGaloisImplication ∧ FamilyFirstComposition.AxisOpenLocusConclusion

def C_13 : Prop := FamilyInductionStep.PrimeDegreeStepOfAbstractParts → SubfieldDescentStep.GermLift → SubfieldDescentStep.LiesSub → SubfieldDescentStep.SatPow → SubfieldDescentStep.GamTriv →
  DescentMinimalPrime.N_join → DescentMinimalPrime.LimitOfDescentsAboveSimpleLimit → DescentMinimalPrime.PTwist → DescentMinimalPrime.OldPointSimpleIntegral → DescentMinimalPrime.SimplePointsFormNeighbourhood →
  SimplePointUniqueComponentImplication → OccurringPointsClosed → SimplePointLifting → SimplePointEtaleOverBase → LimitEigensystemImplication → FirstCompositionValuations.InductionStepOfAxisWeightMap
end ArtinGalois.Fam.FirstHypotheses
