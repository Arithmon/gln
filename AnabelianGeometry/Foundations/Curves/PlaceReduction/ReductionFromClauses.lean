import Mathlib
import AnabelianGeometry.Foundations.Curves.ConstantReduction.GaussValuation
import AnabelianGeometry.Foundations.Curves.ConstantReduction.SubspaceReduction
import AnabelianGeometry.Foundations.Curves.PlaceReduction.Defs

noncomputable section

namespace PadicSections.G.ThetaVarieties

theorem JR_of_placeReduction_clauses (h1 : EveryPlaceHasReduction) (h2 : GaussUnitDivisorReduces) (h3 : PlaceReductionFibreCondition) : CurveWithFormFifthStatement :=
  JR_of_gaussReduction existsGaussReductionRing_holds gaussReductionReducedBases_holds (gaussReductionOfPlaces_of_everyPlaceHasReduction h1 h2 h3)

end PadicSections.G.ThetaVarieties
