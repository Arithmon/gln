import Mathlib
import AnabelianGeometry.Foundations.Curves.FixedPlaces.HurwitzAssembly
import AnabelianGeometry.Foundations.Curves.FixedPlaces.PrimeDegreeStep
import AnabelianGeometry.Foundations.Curves.FixedPlaces.EqualCount
import AnabelianGeometry.Foundations.Curves.FixedPlaces.GenusExists

namespace PadicSections
namespace G

theorem hurwitz_of_match (hM : FixedPlacesMatchUniqueExtension) : HurwitzFixedPlacesOfElement :=
  hurwitzFixedPlacesOfElement_of_primeDegree_of_match hurwitzPrimeDegreeGalois_holds hM

theorem fixedPlacesCountEqOfGroupIso_of_match (hM : FixedPlacesMatchUniqueExtension) : FixedPlacesCountEqOfGroupIso :=
  fixedPlaceCountEq_of_hurwitzFixedPlacesOfElement (hurwitz_of_match hM) fixedField_hasGenus

end G
end PadicSections
