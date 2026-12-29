import AutomorphicForms.UnramifiedPlaces.LocalGroups.Main
import AutomorphicForms.UnramifiedPlaces.LocalGroups.LocalMaps
import AutomorphicForms.UnramifiedPlaces.LocalGroups.DescentSteps

theorem UnramifiedPlaces.sig : GeneralLinearForms.B.St_sig := UnramifiedPlaces.sig_of UnramifiedPlaces.weightTwoAll

theorem UnramifiedPlaces.overQ_holds : GeneralLinearForms.Local.SlicesOverRationalsImplication := UnramifiedPlaces.overQ_of_weightTwoAll UnramifiedPlaces.weightTwoAll

theorem UnramifiedPlaces.pre : GeneralLinearForms.Descent.St_pre := UnramifiedPlaces.pre_of UnramifiedPlaces.weightTwoAll
