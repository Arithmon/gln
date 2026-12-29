import Functoriality.SmallRank.LFunctions.ConverseTheorem.RamifiedWhittakerFunctions
import Functoriality.SmallRank.LFunctions.ConverseTheorem.LocalRepresentations
import Functoriality.SmallRank.LFunctions.ConverseTheorem.LocalGauges
import Functoriality.SmallRank.LFunctions.ConverseTheorem.Convergence
import Functoriality.SmallRank.LFunctions.ConverseTheorem.Unfolding
import Functoriality.SmallRank.LFunctions.ConverseTheorem.MellinInversion
import Functoriality.SmallRank.LFunctions.ConverseTheorem.SpectralExpansion
import Functoriality.SmallRank.LFunctions.ConverseTheorem.EulerProduct
import Functoriality.SmallRank.LFunctions.ConverseTheorem.WhittakerSeries
import Functoriality.SmallRank.LFunctions.ConverseTheorem.Automorphy
namespace UnitaryConverseTheorem
open Cp
theorem converse_theorem_cogdell_piatetskiShapiro (hS : SimpleTraceFormula.SimpleSupercuspidalProperties) (I : AutomorphicTensorProduct.In) : TotallyRealFunctoriality.ConverseTheoremSupercuspidalTwists :=
  have g := gaugeBoundsOfLocalFamilies locF
  converseTheorem_of_local_data hS I locS locF classE (tAut locF g conv (tUV locF g conv (unfoldingOfConvergence conv) mellinInversion_holds spec (tEul hS locF g (unfoldingOfConvergence conv))))
end UnitaryConverseTheorem
