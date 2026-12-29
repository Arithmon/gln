import Mathlib
import AnabelianGeometry.Foundations.PadicHodgeTheory.PeriodRing.Statements
import AnabelianGeometry.Foundations.PadicHodgeTheory.PeriodRingExistence.Reduction
import AnabelianGeometry.Foundations.PadicHodgeTheory.PeriodRingExistence.Construction

namespace PadicSections.G.HilbertFormsHodgeTate

theorem bmaxPeriodRingExistence_of (hTx : PadicSections.G.SectionDatumSenTheory.ExistsTilt₂) (hM1 : M1) : BmaxPeriodRingExistence :=
  bmaxPeriodRingExistence_of_core hTx hM1 PadicSections.G.PeriodRingConstruction.Core_of

end PadicSections.G.HilbertFormsHodgeTate
