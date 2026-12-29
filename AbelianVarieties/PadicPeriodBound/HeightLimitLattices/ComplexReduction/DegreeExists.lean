import AbcConjecture.Foundations.DiagonalArgument
import AbcConjecture.Foundations.Tiling
import AbcConjecture.Foundations.Places.ArithmeticDataOfModel
import AbcConjecture.Foundations.Places.DegreeExistence.InvariantDegree

namespace HeightLimitLattices
open AbcFoundations

theorem base : ∃ A : Arith, Nonempty (Degree A) := by
  obtain ⟨c⟩ := Diagonal.noRingIdentity.liouvilleClass
  obtain ⟨m⟩ := Tiling.model c
  obtain ⟨A⟩ := arith_of_model m
  exact ⟨A, nonempty_degree A⟩

end HeightLimitLattices
