import Functoriality.SmallRank.Assembly.MainTheorems.ModusPonens
import Functoriality.SmallRank.EllipticCurves.TotallyRealModularity.Main
import Functoriality.SmallRank.EllipticCurves.ComplexMultiplication.Criterion
import Functoriality.SmallRank.LFunctions.DedekindConjecture.Main
import Functoriality.SmallRank.Assembly.SolubleTransfers.EulerFactorInduction
import Functoriality.SmallRank.Assembly.SolubleTransfers.SerreConjecture
import Functoriality.SmallRank.Assembly.Ramanujan.Main
import Functoriality.SmallRank.AutomorphicForms.NonSolubleDescent.Main
import Functoriality.SmallRank.Assembly.SatoTate.OnePlace
import Functoriality.SmallRank.Curves.DiagonalCurves.Main
import Functoriality.SmallRank.AutomorphicForms.JacquetLanglands.Main
import Functoriality.SmallRank.EllipticCurves.TwistedModularCurve.Main02
import Functoriality.SmallRank.GaloisRepresentations.HilbertModularForms.Main
namespace ModularityTheorems
theorem ellipticCurves : TotallyRealModularity.Main := TotallyRealModularity.main
theorem dedekind : DedekindConjecture.Dedekind := DedekindConjecture.dedekind
theorem soluble : SolubleTowers.BaseChange ∧ SolubleTowers.Towers ∧ SolubleTowers.Radical ∧ SolubleTowers.ArtinInside ∧ SolubleTowers.DedekindInside := SolubleTowers.main
theorem serreSoluble : SolubleTowers.SerreSoluble := SolubleTowers.serreSoluble
theorem descent : NonSolubleDescent.NonSolubleDescentTheorem := NonSolubleDescent.main
theorem schur : SchurFunctorLifts.TemperedSatoTateOfGeneric ∧ SchurFunctorLifts.OnePlaceCriterion₂ ∧ SchurFunctorLifts.JointSatoTate := ⟨SchurFunctorLifts.theorem1, SchurFunctorLifts.theorem2, SchurFunctorLifts.theorem3⟩
theorem cmCurves : EllipticTateModule.CMEllipticCurveModularHasseWeil := EllipticTateModule.main.1
theorem fermatCurves : DiagonalCurves.Main := DiagonalCurves.main
theorem jacquetLanglands : QuaternionJacquetLanglands.M.JacquetLanglandsWeightTwo := QuaternionJacquetLanglands.main
theorem hilbertGalois : HilbertGaloisRepresentation.Main := HilbertGaloisRepresentation.main
theorem moretBailly : MoretBaillyTheory.MoretBaillyPop := MoretBaillyTheory.mb
end ModularityTheorems
