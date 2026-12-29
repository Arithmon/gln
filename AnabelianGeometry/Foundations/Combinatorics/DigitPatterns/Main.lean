import Mathlib
import AnabelianGeometry.Foundations.Combinatorics.DigitPatterns.Reduction
import AnabelianGeometry.Foundations.Combinatorics.DigitPatterns.Positions
import AnabelianGeometry.Foundations.Combinatorics.DigitPatterns.Rotation
import AnabelianGeometry.Foundations.Combinatorics.DigitFourier.Main
import AnabelianGeometry.Foundations.Combinatorics.DigitBoxes.Main
import AnabelianGeometry.Foundations.Combinatorics.DigitUnionBound.Main

namespace PadicSections
namespace G
namespace DigitBackgroundSet

theorem d6b_holds {K : Type} [Field K] : D6b (K := K) :=
  d6b_of_cut pos_holds digit_rotation_holds four_holds box_holds digit_union_bound_holds

end DigitBackgroundSet
end G
end PadicSections
