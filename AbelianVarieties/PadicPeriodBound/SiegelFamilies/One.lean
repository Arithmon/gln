import AbelianVarieties.PadicPeriodBound.SiegelFamilies.ThetaSeries.ClassicalPropertiesProofs
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.Endomorphisms.FixedPoints
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.Endomorphisms.Immersion
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.Endomorphisms.Openness
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.Endomorphisms.AdditionFormula
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.Discs.Separation
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.Discs.Klein
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.Parts.Part02Law
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.Parts.Part03
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.ThetaSeries.RegularConnection
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.ThetaSeries.RiemannProductFormula
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.ThetaSeries.Support
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.Smoothness.Sheets
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.ThetaEmbedding.CuspLimit
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.ThetaEmbedding.Torus
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.Projection.Main
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.Parts.Frame
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.CompletedBase.ConstantsAndDenominators
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.CompletedBase.EquivariantQuotients
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.CompletedBase.Sheets
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.Rescaling.Bertini
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.Rescaling.LinearParameters
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.LScale
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.ThetaSeries.HalfShift
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.Conclusion.AlgebraicRootMembership

open MumfordTateTateForms.LG.LevelRing
namespace PeriodBoundSiegelFamilies

theorem sup : SupRow := supRow_of stk rieRow_of
theorem sht : ShtRow := shtRow_of parRow_of
theorem imm : ImmRow := immRow_of stk rieRow_of sup
theorem dep : DepRow := depRow_of stk (trnRow_of stk)
theorem ends : EndsRow := endsRow_of stk rieRow_of (trnRow_of stk)
theorem torus : TorusRow := torusRow_of stk rieRow_of sup (halfRow_of stk sup) parRow_of sht
theorem tor : TorStmt := torStmt_of stk rieRow_of sup torus
theorem law : LawRow := lawJoin_of stk rieRow_of sup torus rhoRow_of
theorem mod : ModStmt := nullCone_smoothness_holds stk sup sht imm thetaNullRelationsSpannedByAlgebraic_holds dep ends
theorem dimX : DimX := dimX_of stk sup sht imm thetaNullRelationsSpannedByAlgebraic_holds dep ends
theorem smo : SmoRow := smoRow_of stk sup sht imm thetaNullRelationsSpannedByAlgebraic_holds dep ends (opnRow_of stk sup (fixRow_of stk) ends tor mod)
theorem klein : KleinRow := kleinRow_of stk rieRow_of sup
theorem dil : DilRow := dil_of (projRow_of stk rieRow_of bertRow_of imm mod dimX smo)
  (frameRow_of stk torus law brgRow (growRow_of brgRow) (regRow_of fieldRow) klein)
  (connRow_of imm brgRow (shapeRow_of stk) (growRow_of brgRow) (regRow_of fieldRow)) klein (apartRow_of stk)
  (scaleRow_of fieldRow law brgRow (minimalPolynomialRootsAreSheets_of brgRow) klein (apartRow_of stk))

theorem head1 : Head1 := head1_of law mod tor (largeJoin_of stk smo dep parRow_of unitRow) smo bertRow_of dil (mem_of stk)
  (oneMem_of sup dep parRow_of mod dimX smo)

end PeriodBoundSiegelFamilies
