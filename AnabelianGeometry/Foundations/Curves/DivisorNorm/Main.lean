import Mathlib
import AnabelianGeometry.Foundations.Curves.DivisorNorm.Finiteness
import AnabelianGeometry.Foundations.Curves.DivisorNorm.PrincipalDivisors
import AnabelianGeometry.Foundations.Curves.DivisorPullback.AdditiveUnique02

namespace PadicSections
namespace G

theorem VNormC_holds : ClassFinitenessOfPullback := VNormA_of vPullAdd normOfPrincipalPullback_holds₂

end G
end PadicSections
