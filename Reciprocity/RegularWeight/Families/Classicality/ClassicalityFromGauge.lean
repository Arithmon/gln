import Reciprocity.RegularWeight.Families.DeRhamComplex.Charts
import Reciprocity.RegularWeight.Families.Classicality.ZeroFormQuotient
import Reciprocity.RegularWeight.Families.Classicality.AnnihilatorChain
import Reciprocity.RegularWeight.Families.WeightFlag.ChangeOfFrame
import Reciprocity.RegularWeight.Families.WeightFlag.CoordinateDerivatives
import Reciprocity.RegularWeight.Families.DeRhamComplex.FormKernel
import Reciprocity.RegularWeight.Families.DeRhamComplex.HomotopyIdentities
import Reciprocity.RegularWeight.Families.WeightFlag.MonomialSpan
import Reciprocity.RegularWeight.Families.WeightFlag.BlockTriangularForm
import Reciprocity.RegularWeight.Families.Classicality.PartialWeights

namespace PhiModuleTheory.O

theorem weightFlag_of_gauge (hV : VGauge) : PartialFormsFlag := flagDOf formKerD reprD hV jGauge partEx gaugeFlag

theorem partGenV (hV : VGauge) : PartGen := partGenOf formKerD partialDifferentialEquivariant_holds torsD reprD chartD (weightFlag_of_gauge hV)

theorem clEndV (hV : VGauge) : ClEnd :=
  clEndOf (passOneOf (weightFlag_of_gauge hV)) (partGenV hV) formKer torsT0 fHypEx satLev

end PhiModuleTheory.O
