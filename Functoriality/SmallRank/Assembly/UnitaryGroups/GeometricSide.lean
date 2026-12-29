import Functoriality.SmallRank.TraceFormula.UnitaryGeometricSide.StandardAlgebra
import Functoriality.SmallRank.ClassFieldTheory.CMHeckeCharacters.UnramifiedExtension
import Functoriality.SmallRank.TraceFormula.OrbitalIntegrals.TransferInvariance
import Functoriality.SmallRank.TraceFormula.ParabolicDescent.Resultant
import Functoriality.SmallRank.TraceFormula.ParabolicDescent.Classes
import Functoriality.SmallRank.TraceFormula.OrbitalIntegrals.BlockDiagonalMatrices
import Functoriality.SmallRank.TraceFormula.OrbitalEulerProduct.Main
import Functoriality.SmallRank.TraceFormula.OrbitalIntegrals.Unitary
import Functoriality.SmallRank.TraceFormula.OrbitalIntegrals.Twisted
import Functoriality.SmallRank.TraceFormula.TwistedClasses.Main
import Functoriality.SmallRank.TraceFormula.UnitaryGeometricSide.SumInterchange
import Functoriality.SmallRank.AutomorphicForms.UnitaryDefinitions.SpectralExpansions
import Functoriality.SmallRank.ClassFieldTheory.CMHeckeCharacters.SplitPairRamification
import Functoriality.SmallRank.Adeles.AlgebrasWithInvolution.StrongApproximation
namespace UnitaryTraceFormula
theorem in0 (h : UnitOrbitalIntegralBasics) : LocalInputs₃ := ⟨h, loci, os0, SimpleTraceFormula.soft, UnitaryBaseChange.soft, properness_holds⟩
theorem twistedEllipticCount_of_orbitalBasics (h : UnitOrbitalIntegralBasics) : TwistedEllipticCount₂ := twistedCountReduction_holds (in0 h) weylCharacterFormulaGeneralLinear_holds euler twistedOrbitalFormula_holds orb mpr twistedClassesInAdelicClass_holds
theorem unitaryEllipticCount_of_orbitalBasics (h : UnitOrbitalIntegralBasics) (c : RationalClassesInAdelicClass) : UnitaryEllipticCount₂ := cntu_holds (in0 h) weylCharacterFormulaGeneralLinear_holds euler unitaryOrbitalFormula_holds orb mpr c UnitaryBaseChange.landM
theorem trans (h : UnitOrbitalIntegralBasics) (f : UnitaryFundamentalLemma) : Trans := transferIdentityOfInputs_holds (in0 h) f lap transfer_properties desc mpr euler
end UnitaryTraceFormula
