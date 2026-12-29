import ArtinConjecture.SolubleLayers.LinearMethod.MainTheorems
import ArtinConjecture.SolubleLayers.Complements.LinearMethod.Assembly
import ArtinConjecture.SolubleLayers.Complements.LinearMethod.Assembly.WeakTransfer
import ArtinConjecture.SolubleLayers.Complements.LinearMethod.Assembly.AxisExistence
import ArtinConjecture.SolubleLayers.Complements.LinearMethod.Assembly.LinearImplication
import ArtinConjecture.SolubleLayers.Complements.LinearMethod.Assembly.Families
import ArtinConjecture.SolubleLayers.Complements.LinearMethod.Assembly.LargeScalars
set_option maxHeartbeats 2000000
set_option synthInstance.maxHeartbeats 200000
namespace ArtinSoluble
open Main

theorem L.heads : ArtinGalois.Head.Main ∧ Main.Wide.Head :=
  Main.Wide.heads Main.Partner.A (Partner.B_linear (L.Partner.toB Partner.F fun _ Δ => L.middleAt Partner.F (Partner.B2 Δ)))

end ArtinSoluble
