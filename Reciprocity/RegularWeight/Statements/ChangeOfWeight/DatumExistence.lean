import Reciprocity.RegularWeight.Statements.ChangeOfWeight.StandardBaseChoices
import Reciprocity.RegularWeight.Families.Patching.HeckeSubringExtension

namespace ChangeOfWeight.T
def ReadyExOf : Prop := WeightDescent₂.T.SmallEx → PreEx → WeightStepsThroughBasePlaces → BaseEx → NeedAOf → NeedHOf → NeedGOf → NeedEOf → ReadyEx
end ChangeOfWeight.T
