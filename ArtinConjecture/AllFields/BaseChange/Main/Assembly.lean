import ArtinConjecture.AllFields.BaseChange.Towers.Level
import ArtinConjecture.AllFields.BaseChange.Main.BaseChange
import ArtinConjecture.AllFields.BaseChange.Artin.Unique
import ArtinConjecture.AllFields.BaseChange.Artin.Main
namespace ArtinAllFields
variable {p : ℕ} [Fact p.Prime] {E : ArtinSoluble.ImagQuad p} {O : Type} [CommRing O] [IsCoef p O] {Th : Theory E O}

theorem Theory.ComplexesTheorems.partII (P : Th.ComplexesTheorems) (C : Th.Congruence) : Th.BaseChangeTheorems :=
  ⟨BaseChange₃.levels P, BaseChange₃.baseChange P C, BaseChange₃.artin P C, BaseChange₃.katzUnique P⟩

end ArtinAllFields
