import Mathlib
import AnabelianGeometry.Foundations.ClassFieldTheory.UnramifiedArtinSchreier.FromZetaAndCounts
import AnabelianGeometry.Foundations.Curves.WeilBound.Main
import AnabelianGeometry.Foundations.Curves.PicardPTorsion.UnitRootCount

namespace PadicSections
namespace G
namespace FunctionFieldLFunctionRoots

theorem artinSchreierClassesFiniteTorsion_of_unitRootCount (hZt : StableRankEqUnitRootCount) (hS : ConstantExtensionFrobeniusData) : ArtinSchreierClassesFiniteTorsion :=
  p1_holds_of PicZeroTorsionUnitRoots.TL3_holds hZt PadicSections.w1_holds hS

end FunctionFieldLFunctionRoots
end G
end PadicSections
