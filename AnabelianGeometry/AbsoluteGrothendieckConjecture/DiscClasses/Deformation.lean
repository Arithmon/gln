import AnabelianGeometry.AbsoluteGrothendieckConjecture.DiscClasses.Main
import AnabelianGeometry.AbsoluteGrothendieckConjecture.LeafConnection.Main

namespace AbsoluteGrothendieck.DiscClassDeformation

theorem discClass_deformation_holds (p : ℕ) [Fact p.Prime] : AbsoluteGrothendieck.T0.ThickLeafPointLemma p := discClass_theorem_of_thickLeafTheorem p (AbsoluteGrothendieck.LeafAlmostInvariantDescent.thickLeafTheorem_holds p)

end AbsoluteGrothendieck.DiscClassDeformation
