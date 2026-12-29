import Reciprocity.FontaineMazur.Automorphy.LocalGlobalCompatibility.Assembly
import Reciprocity.FontaineMazur.Automorphy.Main
import Reciprocity.FontaineMazur.DeRham.Main
import Reciprocity.FontaineMazur.Local.Parameters.Main
import Reciprocity.FontaineMazur.Local.Parameters.AtEll.Main
import Reciprocity.FontaineMazur.Local.HodgeTate.Main

namespace FontaineMazurTheory

theorem geometricRepresentationsMatchEverywhere [Automorphy.Borrowed] [Inputs.EllipticCurves] :
    GeometricRepresentationsMatchEverywhere :=
  geometricRepresentationsMatchEverywhere_of geometricRepresentationsAreArithmetic pureRepresentationsAreAutomorphic
    Local.Parameters.matchAwayFromEll Local.Parameters.matchAtEll Local.Hodge.matchOfWeights

end FontaineMazurTheory
