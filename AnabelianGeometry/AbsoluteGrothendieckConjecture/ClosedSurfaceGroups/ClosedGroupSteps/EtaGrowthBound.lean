import AnabelianGeometry.AbsoluteGrothendieckConjecture.ClosedSurfaceGroups.ClosedGroupSteps.EtaGrowth
import AnabelianGeometry.AbsoluteGrothendieckConjecture.ClosedSurfaceGroups.FreeModules.Main

namespace AbsoluteGrothendieck.ClosedSurfaceGroupGalois.ClosedGroupSteps
variable (p : ℕ) [Fact p.Prime]

theorem sc_HI_top : L0.OldEtaComponentsGrowthBound p := sc_HI p (Up.up_HI p)

end AbsoluteGrothendieck.ClosedSurfaceGroupGalois.ClosedGroupSteps
