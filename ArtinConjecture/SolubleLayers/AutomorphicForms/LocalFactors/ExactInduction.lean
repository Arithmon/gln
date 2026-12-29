import ArtinConjecture.SolubleLayers.AutomorphicForms.LocalFactors.Induction.Main
import ArtinConjecture.SolubleLayers.AutomorphicForms.ConductorBounds.StepBound
import ArtinConjecture.GaloisFields.Assembly.CyclicBaseChange.Prerequisites
import ArtinConjecture.GaloisFields.GaloisRepresentations.SmallParameters.LocalFactorBounds
import ArtinConjecture.GaloisFields.AutomorphicForms.IsobaricExponents.Main
import ArtinConjecture.GaloisFields.GaloisRepresentations.WeilDeligne.GammaDeterminesFactors
namespace ArtinSoluble.X.D10
open ConductorStepBounds.Bd (ins)

theorem ExactM_holds : ArtinGalois.ZZ.ExactM := InducedFactors.InductionHypotheses.exactM ⟨ArtinGalois.EJ.jLent_holds.1, ins.main, ins.ops, ins.gam, ins.sum, ins.e22,
  ArtinGalois.EN.localParameterPropositionReduction_holds ins.main ins.base, ins.wc, ArtinGalois.EL.weilRepFourthReduction_holds ins.loc ArtinGalois.E.smallParameterNoCommonPole_holds⟩

end ArtinSoluble.X.D10
