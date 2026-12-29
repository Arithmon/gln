import Mathlib
import AnabelianGeometry.Foundations.LFunctions.SquareCongruence.TwistedCongruence
import AnabelianGeometry.Foundations.LFunctions.Poles.Main
import AnabelianGeometry.Foundations.LFunctions.Poles.PowerSumUniqueness
import AnabelianGeometry.Foundations.LFunctions.Poles.InfinitelyManyPlaces
import AnabelianGeometry.Foundations.LFunctions.Poles.LocalFactors

noncomputable section

namespace PadicSections
namespace G
namespace FunctionFieldLFunctionRoots

theorem pole_of_cheb (hCheb : PoleCheb) : Pole := pole_of poleLoc_holds poleUniq_holds funFieldHasInfinitelyManyPlaces_holds hCheb

theorem twistedTraceFormula₂_of (hX : LratX) (hCheb : PoleCheb) : TwistedTraceFormula₂ := pole_of_cheb hCheb hX

theorem twistedLFunctionPolynomial_of_rationality_of_chebotarev (hX : LratX) (hCheb : PoleCheb) (hCF : HeckeCharacterHasGaloisCharacter) (hHKr : HeckeLFunctionRoots) (hEul : EulerProductCoefficientIdentity) : TwistedLFunctionPolynomial :=
  twistedLFunctionPolynomial_of_twistedTraceFormula (twistedTraceFormula₂_of hX hCheb) hCF hHKr hEul

end FunctionFieldLFunctionRoots
end G
end PadicSections
