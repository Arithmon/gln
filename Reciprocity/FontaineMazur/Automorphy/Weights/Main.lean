import Reciprocity.FontaineMazur.Automorphy.Weights.GeometricTraces
import Reciprocity.FontaineMazur.Automorphy.CMFields.AttachedRepresentations

namespace FontaineMazurTheory

open Automorphy Automorphy.Parameters

theorem hodgeTateWeightsDescend [Borrowed] [Inputs.EllipticCurves] [Correspondence] [Modularity] : HodgeTateWeightsDescend :=
  Weights.descend_of_isComplete fun _ _ => CMFields.isComplete

end FontaineMazurTheory
