import Mathlib
import AnabelianGeometry.Foundations.Curves.DivisorClassField.Clauses
import AnabelianGeometry.Foundations.Curves.DivisorClassField.SixthCondition
import AnabelianGeometry.Foundations.Curves.DivisorClassField.PrincipalInvariance
import AnabelianGeometry.Foundations.Curves.DivisorClassField.ThirdClause
import AnabelianGeometry.Foundations.Curves.DivisorClassField.SeventhCondition
import AnabelianGeometry.Foundations.Curves.DivisorClassField.FourthCondition
import AnabelianGeometry.Foundations.Curves.DivisorClassField.FifthCondition

noncomputable section

namespace PadicSections.G.ThetaVarieties

theorem divisorClassField_of (hRa : PlaceDivisorFifthStatement) (hRb : Rb) (hAc : PlaceDivisorThirdStatement) (hGn : PlaceDivisorTowerClause) (hGv : GenericValuesStatement) (hPv : PlaceDivisorSecondStatement) : J5 :=
  divisorClassField_of_clauses FieldOfClassZero.divisorClassFieldSecondClause_holds (divisorClassFieldThirdClause_of_Ac hAc) (divisorClassFieldFourthClause_of_Ac hAc) (divisorClassFieldFifthClause_of hGn hGv hPv)
    (divisorClassFieldSixthClause_of_Ra hRa) (divisorClassFieldSeventhClause_of hRa hRb)

end PadicSections.G.ThetaVarieties
