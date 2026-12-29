import Reciprocity.RegularWeight.PadicHodgeTheory.DeRhamClasses.SplittingModule
import Reciprocity.RegularWeight.PadicHodgeTheory.DeRhamClasses.FirstOrderPoints
import Reciprocity.RegularWeight.PadicHodgeTheory.PeriodData.GaloisAction
import Reciprocity.RegularWeight.PadicHodgeTheory.PeriodData.KummerIndependence
import Reciprocity.RegularWeight.PadicHodgeTheory.PeriodData.DeRhamClasses

namespace PhiModuleTheory.X
variable (p : ℕ) [Fact p.Prime]
theorem generalCocycleBound : GeneralCocycleBound₂ p :=
  gBnd_of_gCore_of_gPer p (gCore_of p (eulerC p) (gExp p) (kummerCocycleLowerBound_of p (perEx p) (lowB p) (basAll p))) (gPer p)
theorem deRham_classes_adjoint_bound : PeriodModule.H1g p := adjointDeRhamBound_of_generalCocycleBound p (gExAll p) (generalCocycleBound p)
end PhiModuleTheory.X
