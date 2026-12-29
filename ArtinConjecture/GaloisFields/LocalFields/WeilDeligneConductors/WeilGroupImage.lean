import ArtinConjecture.GaloisFields.Statements.BrauerInduction.Basic
import Reciprocity.RegularWeight.PadicGroups.LocalLanglands.Models
import Reciprocity.RegularWeight.GaloisRepresentations.LocalGlobal.WeilDeligneTwists
set_option autoImplicit false
namespace ArtinGalois.BrauerLocalParameter
theorem imSurj_holds : ArtinGalois.BrauerLocalParameter.ImSurj := by
  unfold ArtinGalois.BrauerLocalParameter.ImSurj
  intro x y e w'
  exact (LocalCorrespondence.exIm LocalCorrespondence.exAll' x y e w').exists
end ArtinGalois.BrauerLocalParameter
