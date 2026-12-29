import Mathlib
import AnabelianGeometry.Foundations.GaloisCohomology.KummerDatum.Construction
import AnabelianGeometry.Foundations.GaloisCohomology.KummerDatum.Constants
import AnabelianGeometry.Foundations.GaloisRepresentations.CompatibleCharacters.ThirdClause

namespace PadicSections
namespace G

theorem existsKummerDatumNormalisation_of (hA : TwistsDifferByFrobenius) (hM2 : KummerZeroIffTrivialFamily) : ExistsKummerDatumNormalisation :=
  existsKummerDatumNormalisation_of_twists hA (kummerDatumWithTwists_of (kummerDatumFrobeniusTwist_of
    (kummerDatumTwistEvaluation_of constantSubfieldsClosed_holds (constantOfTrivialKummerFamily_of_fixedRoots fixedRootsImpliesConstant_holds) hM2)))

end G
end PadicSections
