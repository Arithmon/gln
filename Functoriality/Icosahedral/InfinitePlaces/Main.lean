import Functoriality.Icosahedral.AdmissibleExactness
import Functoriality.Icosahedral.InfinitePlaces.GammaFactor
import Functoriality.Icosahedral.InfinitePlaces.GammaSeparation
import Functoriality.Icosahedral.InfinitePlaces.BrauerInduction
import Functoriality.Icosahedral.InfinitePlaces.InducedCharacter
import Functoriality.Icosahedral.InfinitePlaces.EulerFactors
import Functoriality.Icosahedral.InfinitePlaces.ArtinComponents
namespace IcosahedralArtin.ArtinArchimedeanExactness
theorem artinExactAtInfinity_all : ArtinInfiniteComponents := infArt (gx (gLoc w5)) w5 brG mackey_inducedCharacterValues artEul
end IcosahedralArtin.ArtinArchimedeanExactness
namespace IcosahedralArtin.B
theorem exactnessAtInfinitePlaces₂ : ExactnessAtInfinitePlaces := by
  intro _ _ F _ N ρ π hF hM _
  obtain ⟨h1, h2⟩ := IcosahedralArtin.ArtinArchimedeanExactness.artinExactAtInfinity_all F N ρ {π} hF hM
  refine ⟨fun w c hc => ?_, fun w => ?_⟩
  · obtain ⟨a, b, e1, e2, e3⟩ := h1 w c hc
    exact ⟨a, b, e1, e2, (Multiset.singleton_bind _ _).symm.trans e3⟩
  · exact (Multiset.singleton_bind _ _).symm.trans (h2 w)
end IcosahedralArtin.B
