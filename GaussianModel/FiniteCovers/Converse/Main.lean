import GaussianModel.FiniteCovers.MainStatements
import GaussianModel.FiniteCovers.Converse.CharactersAtInfinity
import GaussianModel.FiniteCovers.Converse.Systems.Main

namespace FiniteCoverTheory

instance [FiniteCovers] : FiniteCoverConverse.Converse :=
  ⟨fun inf => Converse.Sides.isAlgebraic inf (Stage.fewCharacters _ inf) (FiniteCovers.out _)⟩

end FiniteCoverTheory
