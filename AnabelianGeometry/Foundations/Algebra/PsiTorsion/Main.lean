import AnabelianGeometry.Foundations.Algebra.PsiTorsion.ReductionModPrime
import AnabelianGeometry.Foundations.Valuations.PsiAtPlaces.Main

noncomputable section

namespace PadicSections
namespace G
namespace Hzk
namespace FrobeniusLevelData

theorem finiteThetaAbsorption_holds : PadicSections.G.Hzk.FrobeniusLevelData.FiniteThetaAbsorption :=
  LatticeBoundFromModPrimeStep.lattice_absorption_of theta_iterate_mem_image_add_prime_ideal

end FrobeniusLevelData
end Hzk
end G
end PadicSections
