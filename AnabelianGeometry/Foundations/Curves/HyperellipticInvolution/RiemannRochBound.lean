import Mathlib
import AnabelianGeometry.Foundations.Curves.Isotriviality.RiemannRochBound
import AnabelianGeometry.Foundations.Curves.HyperellipticInvolution.BoundStatement

namespace PadicSections.G.Mv

theorem mCa_holds (hRR : PadicSections.V.RiemannRochAlgClosed.{0}) : CastelnuovoDegreeLemmas.MCa := castelnuovoGenusBound_holds hRR

end PadicSections.G.Mv
