import Functoriality.SmallRank.EtaleCohomology.HeckeOperatorsOnStrata.HeckeBaseChange
import Functoriality.SmallRank.ModuliSpaces.UnitaryCorrespondences.ClopenGenericFibres
import Functoriality.SmallRank.ModuliSpaces.ComplexUniformisation.Statement
import Functoriality.SmallRank.EtaleCohomology.Duality.QuasiFiniteGenericSplitting
import Functoriality.SmallRank.ModuliSpaces.BailyBorel.Main
import Functoriality.SmallRank.ModuliSpaces.PELModuli.KottwitzConditionDescent
namespace MiddleDegreeVanishing
theorem vanishing_of_weakLefschetz_of_cohV (hU : UniEnd) (hI : IsHeckeCorrespondenceComplex) (hV : MiddleDegreeVanishing.SG.WeakLefschetzDataAtPrincipalLevels) (hL : HeckeCorrespondence.CorLoc) (hP : HeckeCorrespondence.HeckeCorrGeometricPoints) (hE : HeckeCorrespondence.HeckeCorrLegsFiniteEtale)
    (hO : HeckeCorrespondence.ObjAt) (hC : HeckeCorrespondence.ClosedPointsClosure) (hD : OrdAll) (h4 : ∀ (p : ℕ) [Fact p.Prime], EtaleDuality.ProjectiveCorrespondenceStatement (ZMod p) p)
    (hH : ∀ (p : ℕ) [Fact p.Prime], GenericFibreCohomologyKilled (ZMod p) p) (hB : UniformisedCohomology.Main) : Van :=
  van_of (packOf hU locEnd hI hV MiddleDegreeVanishing.SG.Done.shEx hL hP hE hO hC hD traitQ UniformisedCompactification.cmpAll fun p _ => by
    have := IdealConjugateAction.coefZMod p
    exact ⟨EtaleDuality.mainS _ _, injOfOf p (h4 p)⟩) hH hB
end MiddleDegreeVanishing
