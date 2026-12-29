import ArtinConjecture.AllFieldsProofs.RankInduction.AutomorphicCount.Count.Defs
import ArtinConjecture.AllFieldsProofs.AdelicLevels.CountingPlaces.Main
set_option autoImplicit false
set_option maxSynthPendingDepth 3
namespace ArtinAllFieldsProofs.EligibleFormCount.Count

theorem placesY_holds : PlacesY := by
  exact ArtinAllFieldsProofs.CyclotomicLocalResidues.placesY

end ArtinAllFieldsProofs.EligibleFormCount.Count
