import Functoriality.TensorProducts.Assembly.Functoriality
import Functoriality.TensorProducts.Converse.Main
import Functoriality.TensorProducts.Niceness.Main
import Functoriality.TensorProducts.Niceness.OrderedBlockData
import Functoriality.TensorProducts.Assembly.SphericalInducingData
import Functoriality.TensorProducts.Transport.Twist
import Functoriality.TensorProducts.Transport.FieldIsomorphismParameters
namespace FontaineMazurTheory
theorem blocks_of (j : JacquetMapOnStandardModule) (e : ExactU) (m : SphericalComponentReplacement) : Blocks := ⟨autX_holds, j, blkEx, tensorDatumIsNice_holds, e, m, inducingDataSpherical_holds, sphericalConstituentParameter_holds, twC, trRep, trPar⟩
end FontaineMazurTheory
