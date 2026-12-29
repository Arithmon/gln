import ArtinConjecture.GaloisFields.Statements.RankinSelberg.GammaFactor
import ArtinConjecture.GaloisFields.Statements.BaseChange.Steps
import ArtinConjecture.GaloisFields.AutomorphicForms.CyclicBaseChange.Exactness
set_option autoImplicit false
noncomputable section
namespace ArtinGalois.FamilyConductorBounds
def InfGamN : Prop := ArtinGalois.AutomorphicAnalyticInputs.Tree → ArtinGalois.LocalGlobalCompatibilityInputs.Main → ArtinGalois.TwistedNonvanishingTowers₂.SumWeakBaseChangeLemma → ArtinGalois.E.ParameterEqOfGammaFactorEq → ArtinGalois.ExactCyclicBaseChange.CycEx → InfGam
end ArtinGalois.FamilyConductorBounds
