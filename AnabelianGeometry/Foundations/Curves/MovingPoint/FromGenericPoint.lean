import Mathlib
import AnabelianGeometry.Foundations.Curves.MovingPoint.Main02
import AnabelianGeometry.Foundations.Curves.MovingPoint.ConstantPoints02
import AnabelianGeometry.Foundations.Curves.TaylorEvaluation.Main
import AnabelianGeometry.Foundations.Curves.JetDeterminant.Main

namespace PadicSections
namespace G

theorem vBlock_of_gen (hG : GenericDataOfPointwiseAvoidingFinite) : VBlockOut :=
  vTop_of hG vSplAbs pullbackSumPrincipal_holds₂ vDet

end G
end PadicSections
