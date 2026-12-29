import Mathlib
import AnabelianGeometry.Foundations.FundamentalGroups.LevelZeroFiniteness.Reduction
import AnabelianGeometry.Foundations.Assembly.FiniteClasses.Family

namespace PadicSections
namespace G
namespace LevelZeroFinitenessTotal

theorem finiteClassesAtLevelZero_of_levelZeroFiniteness (hL : LevelZeroFiniteness.Fin0Leaf) : GeneralFamilyTypeFiniteness.FiniteClassesAtLevelZero :=
  FiniteClassesLevelZero.fin0_of hL

end LevelZeroFinitenessTotal
end G
end PadicSections
