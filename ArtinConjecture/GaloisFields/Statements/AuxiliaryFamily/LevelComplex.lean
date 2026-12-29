import ArtinConjecture.GaloisFields.Statements.AuxiliaryFamily.LevelHypotheses
import ArtinConjecture.GaloisFields.Statements.FreeQuotients.HeckeOperators
set_option autoImplicit false
namespace ArtinGalois.ZZ
def TensoredLevelOfFreeQuotient : Prop := ArtinGalois.Fam.SpecFreeT → NebentypusSmallLevel → QuotientFreeFinite → TensoredComplexIsLevel
end ArtinGalois.ZZ
