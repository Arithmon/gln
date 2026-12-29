import Mathlib
import AnabelianGeometry.Foundations.GaloisCohomology.KummerTransfer.TransferStep

namespace PadicSections
namespace G

theorem proRWitnessOverFields_of_kummerChar (h : KummerCharOnCyclotomicSubgroup) : ProRWitnessOverFields := proRWitnessOverFields_of_w (transferCharNonvanishing_of_kummerChar h)

end G
end PadicSections
