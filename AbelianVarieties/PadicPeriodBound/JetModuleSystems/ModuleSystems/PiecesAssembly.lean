import AbelianVarieties.PadicPeriodBound.JetModuleSystems.ModuleSystems.PiecesLaws
import AbelianVarieties.PadicPeriodBound.JetModuleSystems.ModuleSystems.GradingProjection
import AbelianVarieties.PadicPeriodBound.JetModuleSystems.ModuleSystems.LengthModuleLaws

open Filter Topology Matrix Fintype NumberField
open scoped NNReal Kronecker
noncomputable section
namespace JetModuleSystems
open AbcFoundations HCone HeightLimitLattices HeightLimitLattices.Gr HeightLimitLattices.WF FiniteLengthSystem PeriodBoundConeSystems
open PeriodBoundJetGap (Fld)
open MumfordTateTateForms.N (Rel Up Lo Sol mx Tri)
theorem pieces_degeneration_graded_limit_laws : (ModuleSystemLawsStatement → DirectSumPiecesStatement) ∧ GradingProjectionStatement ∧ LevelwiseModuleStatement ∧ LayerGroundStatement ∧ LimitLawsStatement := ⟨piecesStatement_of_moduleSystemLaws, @gradingProjectionStatement_holds, @lengthModuleStatement_holds, gradedStatement_holds, @limitLawsStatement_holds⟩

end JetModuleSystems
