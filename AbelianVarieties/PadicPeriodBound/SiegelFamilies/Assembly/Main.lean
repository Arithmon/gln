import AbelianVarieties.PadicPeriodBound.SiegelFamilies.Assembly.RingsAndSystems
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.Smoothness.Main
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.DiscMatrix.RationalMatrices
import AbelianVarieties.PadicPeriodBound.SiegelFamilies.DegreeBounds.Main

open MumfordTateTateForms.LG.LevelRing
namespace PeriodBoundSiegelFamilies

theorem smZ : SiegelFamiliesDef5 := smZRow_of stk der rel
theorem deg : DegRow := degRow_of ex der (newRow_of preRow sheets der) (unvRow_of der) (starRow_of preRow sheets der hq)
theorem slow : Slow2 := slowJoin (dsc smZ) cntRow
theorem core : CoreRow := coreRow_of uni ex horRow_of movRow_of nat mul hatRow_of liftRow_of der smZ tf fld deg (endo smZ) slow

theorem head2 : Head2 := head2_of head1 (algMem_of sheets) core (dsc smZ) cntRow slowJoin frobJoin

end PeriodBoundSiegelFamilies
