import ArtinConjecture.GaloisFields.Algebra.PowerSeriesNormality.HeightOneKernelStatements
import ArtinConjecture.GaloisFields.Algebra.TwistedTrace.IntegralityStatements
import ArtinConjecture.GaloisFields.Algebra.TwistedTrace.SpecialPrimeStatements
set_option autoImplicit false
namespace ArtinGalois.FA
def AlgAll : Prop := UnramifiedExtensionNormality ∧ NormalDomainTensorNormal ∧ TwistedTraceLemmaSpecialPrime ∧ PointsOverMixedCharacteristicDVR ∧ F_degree ∧ CharpolyRootsAtPoint
end ArtinGalois.FA
