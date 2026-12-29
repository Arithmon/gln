import AnabelianGeometry.AbsoluteGrothendieckConjecture.DepthTwo.CuspRelations.Main
import AnabelianGeometry.AbsoluteGrothendieckConjecture.DepthTwo.CuspRelations.CauchyBinetVanishing
import AnabelianGeometry.AbsoluteGrothendieckConjecture.DepthTwo.CuspRelations.CuspFoxDerivatives
import AnabelianGeometry.AbsoluteGrothendieckConjecture.DepthTwo.CuspRelations.EigenRelationFromLeibniz
import AnabelianGeometry.AbsoluteGrothendieckConjecture.DepthTwo.CuspRelations.FoxMatrixAtZero
import AnabelianGeometry.AbsoluteGrothendieckConjecture.DepthTwo.CuspRelations.LeibnizRule
import AnabelianGeometry.AbsoluteGrothendieckConjecture.DepthTwo.CuspRelations.IntegralEigenvectors
import AnabelianGeometry.AbsoluteGrothendieckConjecture.DepthTwo.CuspRelations.TorsionPointVanishing
import AnabelianGeometry.AbsoluteGrothendieckConjecture.DepthTwo.Minors.Main
import AnabelianGeometry.AbsoluteGrothendieckConjecture.DepthTwo.Minors.MinorIdentity
import AnabelianGeometry.AbsoluteGrothendieckConjecture.DepthTwo.TorsionDivision.Main
import AnabelianGeometry.AbsoluteGrothendieckConjecture.DepthTwo.Contraction.AugmentationBound

namespace AbsoluteGrothendieck.SenOperatorDepthTwo

theorem foxDerivProjectionVanishing_holds (p : ℕ) [Fact p.Prime] : foxDerivProjectionVanishing p :=
  AbsoluteGrothendieck.SenOperatorDepthTwo.Core.foxDerivProjectionVanishing_of_cusp_relations_and_minors p AbsoluteGrothendieck.SenOperatorDepthTwo.Core.proj_mul_mul_proj_eq_zero_of_minors (AbsoluteGrothendieck.SenOperatorDepthTwo.Core.foxDerivativeEigenvector_holds (p := p))
    (AbsoluteGrothendieck.SenOperatorDepthTwo.Core.CuspB_of3 p (AbsoluteGrothendieck.SenOperatorDepthTwo.Core.foxMatrix_at_zero_eq_transpose (p := p))
      (AbsoluteGrothendieck.SenOperatorDepthTwo.Core.senOperator_leibniz (p := p)) (AbsoluteGrothendieck.SenOperatorDepthTwo.Core.one_sub_senMatrix_eigenvector_of_leibniz (p := p)))
    (AbsoluteGrothendieck.SenOperatorDepthTwo.Core.logDerivationVanishesAtTorsion_holds (p := p)) AbsoluteGrothendieck.SenOperatorDepthTwo.D.minor_eq_zero_of_ker_rank AbsoluteGrothendieck.SenOperatorDepthTwo.D.firstOrder_minor_identity_of_ker_rank
    (AbsoluteGrothendieck.SenOperatorDepthTwo.E.division_at_torsion_points (p := p)) (AbsoluteGrothendieck.SenOperatorDepthTwo.K.augmentationBoundAtTorsionPoints_holds (p := p))

end AbsoluteGrothendieck.SenOperatorDepthTwo
