import Reciprocity.FontaineMazur.Automorphy.Conditional.Main
import Reciprocity.FontaineMazur.Automorphy.HasseWeil.Main
import Reciprocity.FontaineMazur.Automorphy.HasseWeil.EulerFactors.Main
import Reciprocity.FontaineMazur.Automorphy.Parameters.LocalGlobalCompatibility

namespace FontaineMazurTheory

open Automorphy Automorphy.Parameters

theorem hasseWeilWithTrueFactors [Borrowed] [Inputs.EllipticCurves] [Correspondence] [Modularity] : HasseWeilWithTrueFactors :=
  hasseWeilWithTrueFactors_of isLocalLanglands

end FontaineMazurTheory
