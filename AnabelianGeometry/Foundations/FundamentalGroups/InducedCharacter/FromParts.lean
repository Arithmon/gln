import Mathlib
import AnabelianGeometry.Foundations.FundamentalGroups.InducedCharacter.FromTwoParts
import AnabelianGeometry.Foundations.FundamentalGroups.InducedCharacter.SumFromParts
import AnabelianGeometry.Foundations.FundamentalGroups.InducedCharacter.Membership

namespace PadicSections
namespace G

theorem levelZeroClauseViaMackey_of_parts (hC1 : LevelZeroCyclicClassLocallyConstant) (hL : LevelOfIndexPrimeTo) (hK : KummerInducedCharacterAtLevel) : LevelZeroClauseViaMackey :=
  levelZeroClauseViaMackey_of (partnersMemSmallIndex_of hC1) (inducedCharacterAtPartners_of hL hK)

end G
end PadicSections
