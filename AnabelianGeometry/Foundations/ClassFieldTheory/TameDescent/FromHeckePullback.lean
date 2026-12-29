import Mathlib
import AnabelianGeometry.Foundations.ClassFieldTheory.TameDescent.FromConstantGrowth
import AnabelianGeometry.Foundations.FieldTheory.ConstantExtensions.Existence
import AnabelianGeometry.Foundations.FieldTheory.ConstantExtensions.FinitelyManyPlacesOver
import AnabelianGeometry.Foundations.FieldTheory.ConstantExtensions.Uniformizers

noncomputable section

namespace PadicSections
namespace G
namespace FunctionFieldLFunctionRoots

theorem tameExistenceDescent_of6 (hB : ExistsLargeSepConstantExtension) (hP : HeckeCharacterPullback) (hD : GaloisCharacterDescentSubgroup) : TameExistenceDescent :=
  tameExistenceDescent_of5 existsSepConstantExtension_holds cFDOverFinL_holds cFDUnifL_holds hB hP hD

end FunctionFieldLFunctionRoots
end G
end PadicSections
