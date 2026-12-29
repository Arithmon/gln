import Functoriality.SmallRank.LFunctions.RankinSelberg.Statements
import Functoriality.SmallRank.RealGroups.ArchimedeanWhittaker.Defs
import Functoriality.SmallRank.Statements.BaseChangeAndInduction.ConverseTheorem
import Functoriality.SmallRank.LFunctions.Asai.FlickerIntegral
import Functoriality.SmallRank.LFunctions.Asai.Statement02
import Functoriality.SmallRank.AutomorphicForms.Ramanujan.Statement
import Functoriality.SmallRank.Statements.Ramanujan.InfinitePlaceBound
import Functoriality.SmallRank.Statements.Ramanujan.MatrixCoefficients
import Functoriality.SmallRank.LFunctions.LandauSiegelZeros.LevelsAndExponents
import Functoriality.SmallRank.Statements.BaseChange.QuadraticAutomorphicInduction
import Functoriality.SmallRank.Statements.BaseChange.ArthurClozel
import Functoriality.SmallRank.AutomorphicForms.CyclicBaseChange.Statement
import Functoriality.SmallRank.LFunctions.Asai.Statement
import Functoriality.SmallRank.Statements.CMFields.TensorSymmetricPowers
import Functoriality.SmallRank.PadicGroups.LocalLanglands.ExactParameters
import Functoriality.SmallRank.LFunctions.UnitaryConverse.SemilocalStatements
import Functoriality.SmallRank.AutomorphicForms.ClozelConjugation.FixedFieldOfComplex
import Functoriality.SmallRank.Analysis.ExponentialPolynomials.Statement
import Functoriality.SmallRank.Statements.CuspForms.Defs
import Functoriality.SmallRank.EllipticCurves.Conductor.SatakeTransport
set_option autoImplicit false
namespace ArtinGalois.CuspFormRankinSelbergHypotheses
structure RankinSelbergHypotheses : Prop where
  js : RankinSelbergTheory.JacquetShalikaBound₂
  part : RankinSelbergTheory.Part
  ent : RankinSelbergTheory.Ent
  fe : RankinSelbergTheory.GlobalFunctionalEquation₂
  mbx : ArchimedeanWhittakerTheory.MbX
  ms : RankinSelbergTheory.ArchimedeanComponentProperty
  h2 : RankinSelbergTheory.H2
  isobaricStrongMultiplicityOne₃ : BaseChangeAndInduction.UnitaryIsobaricStrongMultiplicityOne
  splitStrongMultiplicityOne₄ : CyclicBaseChange.A.SplitStrongMultiplicityOne₃
  topC : CyclicBaseChange.FinitePlaceExponentLeOfAE
  boundTowardsRamanujan : CyclicBaseChange.BoundTowardsRamanujanAE
  boundU : CyclicBaseChange.HeckeUEigenvalueBound
  boundInf : CyclicBaseChange.InfinitePlaceBoundTowardRamanujan
  ram : CyclicBaseChange.RamanujanTemperedOfSquareIntegrableCoefficient
  glob : BaseChangeAndInduction.Glob
  expF : BaseChangeAndInduction.LocalExponentBounds
  uniP : LocalLanglandsCorrespondence.UnitaryCuspidalParameters
  exP : LocalLanglandsCorrespondence.ExP
  lemG : BaseChangeAndInduction.GammaComparisonOverExtensions
  divLoc : BaseChangeAndInduction.DivLoc
  locN : BaseChangeAndInduction.WeakLiftNonSplitProperties
  supercuspidalGlobalisation₄ : BaseChangeAndInduction.SupercuspidalGlobalisation
structure Loc : Prop where
  jacquetPiatetskiShapiroShalika₂ : AutomorphicRepresentationsGL.JPSSRankinSelbergLocalFactors
  llc : AutomorphicRepresentationsGL.SupercuspidalCorrespondenceExists
  z97 : AutomorphicRepresentationsGL.UnlinkedSegmentsIrreducible
  locS : CyclicBaseChange.L.GenericFixedVectorLevelBound
  locP : CyclicBaseChange.L.CuspidalPairExponentBound
  du : ∀ (W W' : Type) [Fintype W] [Fintype W'] (n : ℕ), LocalHarmonicAnalysis.StrongMultiplicityOne₂.WhittakerFunctionalUniqueness₃ W W' n
  artEps : TotallyRealModularity.EllipticConductor.EpsilonExponentArtinConductor
structure FlickerConverseHypotheses : Prop where
  unfolding₄ : CMBaseChange.AsaiUnfolding
  locU : CMBaseChange.AsaiUnramifiedLocalIntegral
  locB : CMBaseChange.AsaiLocalIntegralAnyPlace
  arch : CMBaseChange.Arch
  jf : CyclicBaseChange.A.DominatedFamilyContinuation
  globP : CyclicBaseChange.A.FlickerIntegralContinuation
  dist : CyclicBaseChange.A.Dist
  tspec : UnitaryConverseTheorem.LeviDiscreteSpectrumComponents
  l53 : CellEstimates.ExpPolynomialsAndLatticeHeights.ExponentialPolynomialOfTwoRecurrences
structure Tr : Prop where
  bcC : CyclicBaseChange.CyclicBaseChangeTotallyComplex
  indQ : CyclicBaseChange.QuadraticInductionTotallyComplex
  x16 : TotallyRealFunctoriality.CMExtensionIsobaricStatement
  pq : CyclicBaseChange.C.SmallParametersDetermined
structure DefiniteUnitaryHypotheses : Prop where
  inp : UnitaryBaseChange.LocalGlobalInputs₂
  up : UnitaryBaseChange.AbstractAscent
  down : UnitaryBaseChange.AbstractDescentMultiplicity
  hp : UnitaryBaseChange.UnitsCuspidalMultiplicityBound
  gd : UnitaryBaseChange.DefiniteGroupTraceIdentity
  ida : UnitaryBaseChange.TwistedTraceIdentity
  cnt : UnitaryBaseChange.Count
  landM : UnitaryBaseChange.LandherrMatrixAlgebra
  definiteFrameExists₂ : UnitaryBaseChange.ClozelConjugateForm.DefiniteFrameExists
  seed : UnitaryBaseChange.ClozelConjugateForm.ExistsSupercuspidalForm
structure Dic : Prop where
  isoB : RamanujanSelberg.AdelicModelComparisonProperties
  isoC : RamanujanSelberg.AdelicModelFunctionTransfer
  isoD : RamanujanSelberg.AdelicModelCuspidalityTransfer
  infE : RamanujanSelberg.AdelicModelInfCharTransfer
  spec1 : RamanujanSelberg.CuspFormPairsWithCuspidal
  spec2 : RamanujanSelberg.Spec2
  bdd : RamanujanSelberg.Bdd
  hkL : RamanujanSelberg.HkL
  satU : RamanujanSelberg.SatakeLocalComponentProperties
  locD : RamanujanSelberg.LinkedFormLocalComparison
  upV : RamanujanSelberg.UpV
  upH : RamanujanSelberg.UpH
structure All : Prop where
  rs : RankinSelbergHypotheses
  loc : Loc
  fl : FlickerConverseHypotheses
  tr : Tr
  un : DefiniteUnitaryHypotheses
  dic : Dic
end ArtinGalois.CuspFormRankinSelbergHypotheses
