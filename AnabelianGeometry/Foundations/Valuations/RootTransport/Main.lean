import Mathlib
import AnabelianGeometry.Foundations.FieldTheory.FixedRootCount.ConstantsAlgebraicallyClosed
import AnabelianGeometry.Foundations.Valuations.RootTransport.FromClosedCase

noncomputable section

namespace PadicSections
namespace G

theorem rootCountTransferAtPlace_holds : PadicSections.G.RootCountTransferAtPlace := rc1Trans_of rc1Closed_holds

end G
end PadicSections

end
