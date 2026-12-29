import AnabelianGeometry.Foundations.Assembly.KummerReduction.Reduction
import AnabelianGeometry.Foundations.LocalFields.Teichmuller.Lift
import AnabelianGeometry.Foundations.Assembly.ConstantBaseChange.Main
import AnabelianGeometry.Foundations.Assembly.KummerClasses.Main

namespace PadicSections
namespace G

theorem h0_of_open (hY : KummerReductionSourceData.ReductionHypothesisOfKummer) (hM : KummerReductionSourceData.ModelsWithoutBaseChange) (hT : KummerReductionSourceData.TgtEx) (hC : KummerReductionSourceData.CoreM) :
    FiniteFieldElementStatement :=
  KummerReductionSourceData.top' KummerReductionSourceData.kummerSourceDichotomy_holds KummerReductionSourceData.constantBaseChange_holds hY teichmuller_lift_exists_holds hM hT hC

end G
end PadicSections
