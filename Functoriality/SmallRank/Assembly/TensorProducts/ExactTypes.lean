import Functoriality.SmallRank.AutomorphicForms.TensorProducts.UnipotentTypes
import Functoriality.SmallRank.GaloisRepresentations.TensorProductLifting.Main
import Functoriality.SmallRank.AutomorphicForms.Temperedness.RankFive
import Functoriality.SmallRank.AutomorphicForms.CMBaseChange.Main
import Functoriality.SmallRank.AutomorphicForms.Temperedness.WeightZero
section
namespace CMBaseChange
open PolarisedDeformation
theorem tt2Main (S : IsobaricInputs) (R : InR) (g : UnitarySimilitudeShimura.GaloisRepOfCuspidalGL) (c : UnitaryBaseChange.ClozelU) (a : AutomorphicTensorProduct.GammaComparisonOfEqualSatake) (a' : AutomorphicTensorProduct.WeakProductFinitePlacesNonunitary)
    (b : AutomorphicTensorProduct.SupportCharsFromGamma) (d : BaseChangeAndInduction.DivLoc) (p : BaseChangeAndInduction.PatchI) : ParahoricTensorTransfer :=
  parahoricTensorTransfer_holds (chainHypotheses_of_inputs S R g c a b d) (coreMain (chainHypotheses_of_inputs S R g c a b d)) (seedMain (chainHypotheses_of_inputs S R g c a b d)) a' b p
end CMBaseChange
end
section
end
