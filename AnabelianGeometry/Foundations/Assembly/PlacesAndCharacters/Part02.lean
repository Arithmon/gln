import Mathlib
import AnabelianGeometry.Foundations.Assembly.PlacesAndCharacters.Part01
import AnabelianGeometry.Foundations.Valuations.Approximation.Main
import AnabelianGeometry.Foundations.GaloisCohomology.KummerReadings.Main

namespace PadicSections
namespace G

theorem blockT_holds : BlockT :=
  blockT_of_open fixedFieldApproximation_holds (degreeCompCongrOverFields_of (proRWitnessOverFields_of_ap fixedFieldApproximation_holds))

end G
end PadicSections
