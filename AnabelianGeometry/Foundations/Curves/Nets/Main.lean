import AnabelianGeometry.Foundations.Curves.Nets.MembersThroughPoint
import AnabelianGeometry.Foundations.Curves.NetOfFunctions.ChoiceOfNetReduction
import AnabelianGeometry.Foundations.Curves.NetOfFunctions.SimplePoles
import AnabelianGeometry.Foundations.Curves.NetOfFunctions.Derivation
import AnabelianGeometry.Foundations.Curves.NetOfFunctions.Part06
import AnabelianGeometry.Foundations.Curves.NetOfFunctions.Part02
import AnabelianGeometry.Foundations.Curves.NetOfFunctions.Part03
import AnabelianGeometry.Foundations.Curves.NetOfFunctions.BasePointFree
import AnabelianGeometry.Foundations.Curves.NetOfFunctions.TangentUnique
import AnabelianGeometry.Foundations.Curves.NetOfFunctions.Part01
import AnabelianGeometry.Foundations.Curves.NetOfFunctions.Lines
import AnabelianGeometry.Foundations.Curves.NetOfFunctions.DivisorOfScalarMultiple
import AnabelianGeometry.Foundations.Curves.NetOfFunctions.DivisorUnique
import AnabelianGeometry.Foundations.Curves.NetOfFunctions.LinearCombination
import AnabelianGeometry.Foundations.Curves.NetOfFunctions.Part04
import AnabelianGeometry.Foundations.Curves.NetOfFunctions.ReducedAtPlace
import AnabelianGeometry.Foundations.Curves.NetOfFunctions.Part05

namespace PadicSections
namespace G

variable {k F : Type} [Field k] [Field F] [Algebra k F]

theorem dualCoordsGenerateFieldOfGen_holds (p : ℕ) : DualCoordsGenerateFieldOfGen k F p := by
  intro y g Z B0 W δ H hG hδ hb hc
  obtain ⟨hFF, hk, hch, hp, -⟩ := id H
  have := Fact.mk hp
  have := hk
  have := hch
  exact adjoin_dual_coords_eq_top p hFF δ y g hδ hc hb

theorem goodNetChoice_holds (p : ℕ)  : GoodNetChoice k F p :=
  goodNetChoice_of_homogeneousDualForm k F p (goodNetChoiceExists_holds k F p) (derivationExists_holds k F p) (netGeneratesField_holds (k := k) (F := F) p)
    (secondDerivNeZero_holds (k := k) (F := F) p) (dualCoordsGenerateFieldOfGen_holds p) (dualCurveFormExistsOfGen_holds k F p) (netLinearIndependent_holds k F p)
    (netMemberExists_holds k F p) (netBasePointFree_holds k F p) (tangentMemberExists_holds k F p) (tangentMemberUnique_holds k F p)
    (nonreducedTangentsFinite_holds k F p) (homogeneousDualFormProperty_holds k F p) (pencilNonreducedFinite_holds k F p)

end G

theorem netExistsOddChar_holds (k F : Type) [Field k] [Field F] [Algebra k F] (p : ℕ)  : G.NetExistsOddChar k F p :=
  G.netExistsOddChar_of_choice_effective p (G.goodNetChoice_holds p) (G.membersThroughPointHyperplaneEff_holds k F)
    (G.divisorConstMul_holds k F) (G.divisorUniqueAlgClosed_holds k F)

end PadicSections
