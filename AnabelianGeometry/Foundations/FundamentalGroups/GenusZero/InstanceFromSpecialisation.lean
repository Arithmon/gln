import Mathlib
import AnabelianGeometry.Foundations.FundamentalGroups.GenusZero.NumberFieldInstance
import AnabelianGeometry.Foundations.FundamentalGroups.CuspInertia.CanonicalCuspElements
import AnabelianGeometry.Foundations.FundamentalGroups.GenusZero.Surjective
import AnabelianGeometry.Foundations.FundamentalGroups.GenusZero.CuspGroupInvariance
import AnabelianGeometry.Foundations.NumberFields.GoodPlaces.Cofinite
import AnabelianGeometry.Foundations.FundamentalGroups.GenusZero.InnerInertia
import AnabelianGeometry.Foundations.FundamentalGroups.GenusZero.DataAtGoodPlace

namespace PadicSections
namespace G

open GenusZeroSpecialisation

theorem genusZeroNumberFieldInstance_holds (hS : ExistsSpecialisationIsomorphism) : GenusZeroNumberFieldInstance :=
  genusZeroNumberFieldInstance_of
    { surj := galoisLiftsToTower_holds
      numberFieldCompatibility := exists_canonical_cusp_elements
      keeps := keeps_cusps_of_fixed
      good := exists_finite_good_off
      inn := genusZero_lemma1 hS exists_finite_good_off
      atU := goodPlaceFrobeniusData_of hS galoisLiftsToTower_holds }

end G
end PadicSections
