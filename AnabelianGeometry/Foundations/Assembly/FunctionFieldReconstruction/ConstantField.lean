import Mathlib
import AnabelianGeometry.Foundations.Curves.OpenSubgroupField.DivisorProperties
import AnabelianGeometry.Foundations.Curves.ConstantField.Main
import AnabelianGeometry.Foundations.Curves.OpenSubgroupField.Main
import AnabelianGeometry.Foundations.Curves.FunctionFieldTower.PlaceRestriction
import AnabelianGeometry.Foundations.Curves.ConstantField.ConstantsComparison

namespace PadicSections
namespace G

theorem tLeaves : TLeaves := ⟨tGenLeaf, tConstLeaf, tKLeaf, tFunLeaf, tResLeaf⟩

theorem constants_isAlgClosed_holds : ConstantsAlgClosed := constant_subfield_isAlgClosed tLeaves tAkLeaf

theorem level_isFunField_holds : LevelIsFunctionField := constant_subfield_function_field tLeaves tAkLeaf

end G
end PadicSections
