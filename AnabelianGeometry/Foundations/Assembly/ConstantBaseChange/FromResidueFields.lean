import Mathlib
import AnabelianGeometry.Foundations.Assembly.ConstantBaseChange.FromChoice
import AnabelianGeometry.Foundations.FieldTheory.ConstantBaseChange.FromGaloisClosure
import AnabelianGeometry.Foundations.FieldTheory.GaloisClosureCompositum.Main
import AnabelianGeometry.Foundations.FieldTheory.CompositumFunctionField.Main

noncomputable section

namespace PadicSections
namespace G
namespace KummerReductionSourceData

theorem of_qr (hR : CompositumRationalPlaces) : GaloisSideBaseChange :=
  etaleBaseChangeTopIso_of (extensionChoice_of_galoisClosure (existsGaloisClosureRationalPlaces_of compositumConstants_proof hR))

end KummerReductionSourceData
end G
end PadicSections
