import ArtinConjecture.GaloisFields.Families.TowerBaseChange.Defs
import ArtinConjecture.GaloisFields.Families.Statements.IntermediateStatements
import ArtinConjecture.GaloisFields.Statements.Automorphy.MainTheoremsDescent
set_option autoImplicit false
namespace ArtinGalois.Fam
def ToralBaseChangeOfLocalCorrespondence : Prop := L3a → CyclicBaseChangeHypothesis → BaseChangeIsobaricSum → BaseChangeLocallyExact → StrongMultiplicityOneHypothesis → ArtinGalois.BEnd.StrongMultiplicityOneUnitarySums₂ → LocalCorrespondence.LLC → InLev → ToralCuspidalBaseChange
end ArtinGalois.Fam
