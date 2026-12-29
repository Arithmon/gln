import Mathlib
import AnabelianGeometry.Foundations.Curves.ReductionConnectedness.OfBoundedCoordinates
import AnabelianGeometry.Foundations.Curves.BoundedCoordinates.IntegralBasis
import AnabelianGeometry.Foundations.Curves.BoundedCoordinates.TraceMatrixInvertible
import AnabelianGeometry.Foundations.Curves.BoundedCoordinates.CramerRule
import AnabelianGeometry.Foundations.Curves.BoundedCoordinates.GaussLemma
import AnabelianGeometry.Foundations.Curves.BoundedCoordinates.IntegralTrace
import AnabelianGeometry.Foundations.Valuations.AttainedBound.PolynomialCriterion
import AnabelianGeometry.Foundations.Curves.ReductionRiemannRoch.GaussInversion
import AnabelianGeometry.Foundations.Valuations.GaussValuation.ExtensionExists

namespace PadicSections
namespace G

theorem GrdNineC_holds : ReductionGraphConnected :=
  GrdNineC_of_cut GrdNineCCutBasis_holds
    (GrdNineCCutT_coord GrdNineCCutTFin_holds
      (GrdNineCCutTTr_of (GrdNineBIntD_int GrdGaussEx_holds) (grdNineAFormsPoly_of GrdGaussEx_holds))
      GrdNineCCutTDet_holds GrdNineCCutTGauss_holds)

end G
end PadicSections
