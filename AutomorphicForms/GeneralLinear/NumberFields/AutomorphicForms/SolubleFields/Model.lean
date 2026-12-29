import AutomorphicForms.GeneralLinear.NumberFields.AutomorphicForms.SolubleFields.DescentSteps
import AutomorphicForms.GeneralLinear.NumberFields.AutomorphicForms.SolubleFields.RepresentedSystems
import AutomorphicForms.GeneralLinear.NumberFields.AutomorphicForms.SolubleFields.InductionInStages
import AutomorphicForms.GeneralLinear.NumberFields.AutomorphicForms.SolubleFields.ProjectionFormula
import AutomorphicForms.GeneralLinear.NumberFields.AutomorphicForms.SolubleFields.SystemProperties
import AutomorphicForms.GeneralLinear.NumberFields.AutomorphicForms.SolubleFields.InductionAndRestriction
import AutomorphicForms.GeneralLinear.NumberFields.AutomorphicForms.SolubleFields.HeckeCharacterCombinationFactor

namespace GeneralLinearForms.OneLevel
open GeneralLinearForms.Soluble

theorem s_scene : SettingExists := fun C =>
  have ⟨L, _, _, Θ, M, hE, liftingCondition, tied, cond, ⟨P⟩⟩ := s_tied C
  have r := s_rules C L Θ hE
  ⟨⟨M, P, _, C, cond, liftingCondition, tied, r, s_move s_stages s_proj M _ liftingCondition tied r, s_factor GoodFieldModel.s_lrInd _ r⟩⟩

end GeneralLinearForms.OneLevel
