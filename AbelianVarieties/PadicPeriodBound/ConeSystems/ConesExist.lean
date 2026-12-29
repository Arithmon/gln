import AbelianVarieties.PadicPeriodBound.ConeSystems.ConeSystem
import AbelianVarieties.PadicPeriodBound.ConeSystems.GradingBinaryCuts
import AbelianVarieties.PadicPeriodBound.ConeSystems.LowConeLaws
import AbelianVarieties.PadicPeriodBound.ConeSystems.ConesAtPrimes
import AbelianVarieties.PadicPeriodBound.ConeSystems.ConesAtPlaces
import AbelianVarieties.PadicPeriodBound.ConeSystems.GradedConesAtPlaces

namespace PeriodBoundConeSystems
theorem groundStatement_holds : GroundStatement :=
  ground_of (kGoal @sysGoal @blkGoal @cutGoal) (cones_at_primes @sysGoal @cutGoal) @cones_at_places (graded_cones_at_places @blkGoal @cutGoal) smallField_rat
end PeriodBoundConeSystems
