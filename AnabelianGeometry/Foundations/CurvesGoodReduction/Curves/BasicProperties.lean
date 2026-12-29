import Mathlib
import AnabelianGeometry.Foundations.CurvesGoodReduction.Curves.PlacesOfFiniteExtension
import AnabelianGeometry.Foundations.CurvesGoodReduction.Curves.PlacesDegreeOne
import AnabelianGeometry.Foundations.CurvesGoodReduction.Curves.KahlerDifferentialsRank

namespace PadicSections
namespace V

theorem CBaseT_base : CurveBasicProperties.{0} := CPBase_main CPDeg1_main finrank_kaehler_funField_eq_one

end V
end PadicSections
