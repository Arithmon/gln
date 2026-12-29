import Mathlib
import AnabelianGeometry.Foundations.AbelianVarieties.ThetaPullbackSum.Extension
import AnabelianGeometry.Foundations.AbelianVarieties.ThetaZeroFiniteness.Main
import AnabelianGeometry.Foundations.Assembly.ThetaFunctions.Products
import AnabelianGeometry.Foundations.Assembly.ThetaFunctions.Jacobian
import AnabelianGeometry.Foundations.Curves.PlaceSpecialization.Extension
import AnabelianGeometry.Foundations.Curves.ConstantReduction.Main04
import AnabelianGeometry.Foundations.Curves.GenericValues.Main

namespace PadicSections.G.Mv

open PadicSections.G PadicSections.G.ThetaVarieties

theorem thetaPullback_morphism_add : Ktd :=
  thetaPullback_sum_of_extension (ThetaMorphismSumExtensionProof.ext_of
    (thetaZeroPlacesFinite_of_hypotheses (placeDivisorEleventhStatement_of jR_holds) jR_holds genericValuesStatement_holds Products₂.s0a Products₂.s0b JacobianConstruction.j8L)
    (placeDivisorEleventhStatement_of jR_holds) jR_holds genericValuesStatement_holds JacobianConstruction.j8L)

end PadicSections.G.Mv
