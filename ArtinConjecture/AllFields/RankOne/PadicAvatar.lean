import ArtinConjecture.AllFieldsProofs.Statements.KatzMeasureRankOne.Properties
import ArtinConjecture.SolubleLayers.ZetaCocycles.PadicHeckeCharacter
namespace ArtinAllFields.RankOneForms

theorem padicAvatarExists_holds : ArtinAllFieldsProofs.C.KatzMeasureRankOne.PadicAvatarExists := by
  intro p _ ι π one
  obtain ⟨η, k, h⟩ := π.exists_isHecke one
  exact (ArtinSoluble.Z.exists_padicAvatar ι h.alg).imp fun _ => h.isPadicAvatar_iff.2

end ArtinAllFields.RankOneForms
