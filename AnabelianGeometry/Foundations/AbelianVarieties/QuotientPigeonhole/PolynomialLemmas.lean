import Mathlib
import AnabelianGeometry.Foundations.AbelianVarieties.QuotientPigeonhole.GenericRatios
import AnabelianGeometry.Foundations.AbelianVarieties.QuotientPigeonhole.HomogeneousScaling
import AnabelianGeometry.Foundations.AbelianVarieties.QuotientPigeonhole.TranscendenceDegree
import AnabelianGeometry.Foundations.AbelianVarieties.QuotientPigeonhole.FiniteRoots

noncomputable section

namespace PadicSections.G.ZarhinThetaJacobians

theorem homogeneousRootsFinite_holds : HomogeneousRootsFinite := by
  intro K Ω _ _ _ L h D G τ w hG0 hG hτ hw0 hwm hwl
  exact finite_roots_aeval_last_variable L h D G τ w hG0 hG hτ hw0 hwm hwl

theorem homogeneousScaling_holds : HomogeneousScaling := by
  intro K Ω _ _ _ L r D G v c hG
  exact aeval_const_mul_of_isHomogeneous L G v c hG

theorem autPreservesGeneric_holds : AutPreservesGeneric := autPreservesGeneric_via_trdeg

end PadicSections.G.ZarhinThetaJacobians
