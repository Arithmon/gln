import Mathlib
import AnabelianGeometry.Foundations.FundamentalGroups.KummerTransfer.OfCoverAndTransferKey
import AnabelianGeometry.Foundations.FieldTheory.KummerTransfer.MainKey

noncomputable section

namespace PadicSections
namespace G

theorem universalTransfer_of_cover (hC : KummerKernelLayerCyclicCover) : NormCorestrictionKeyStatement := universalTransfer_of_cover_of_transfer hC key_transfer_norm_of_isOpen

end G
end PadicSections

end
