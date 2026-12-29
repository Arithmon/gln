import Mathlib
import AnabelianGeometry.Foundations.FundamentalGroups.ChainLifting.MoebiusCoordinate
import AnabelianGeometry.Foundations.Valuations.AttainedBound.DependentFormBasic

namespace PadicSections
namespace G

theorem closureResidueFieldIsAlgClosed_holds : ClosureResidueFieldIsAlgClosed := fun _ _ u => GrdNineADropBasic_res_algClosed u

end G
end PadicSections
