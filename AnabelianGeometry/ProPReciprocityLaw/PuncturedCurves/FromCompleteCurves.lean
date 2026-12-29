import AnabelianGeometry.ReciprocityLaw.HodgeTateWeights.FillingLayers
import AnabelianGeometry.ProPReciprocityLaw.Eigenforms.Towers.Layers
import AnabelianGeometry.ProPReciprocityLaw.PuncturedCurves.GluingOfFillings
import AnabelianGeometry.ProPReciprocityLaw.PuncturedCurves.WeilNumbersOfLayers
import AnabelianGeometry.ProPReciprocityLaw.PuncturedCurves.Statement

set_option autoImplicit false

namespace MainClauses.AnabelianReciprocity.ProP.Punctured
open AnabelianReciprocityLaw

theorem proPReciprocityWithCusps_of_proPReciprocity (galois : GaloisSteps) (law : ReciprocityLaw) (complete : ProPReciprocity) :
    ProPReciprocityWithCusps := by
  intro p _ K _ _ X odd hX
  have fillings (weil : HasWeilLayers p X) : FillingsAreCurves p X := fun Y X' g F hg surface =>
    Descent.nonempty_proModel <| (complete p g Y.L X' odd hg surface F.cuspGroups).1.2 fun _ V =>
      weil _ (Weights.Filling.pullbackLayer F V)
  have h : IsPuncturedCurve p X ↔ HasWeilLayers p X :=
    ⟨hasWeilLayers_of_isPuncturedCurve law hX, fun weil => (fillings weil).isPuncturedCurve odd hX⟩
  exact ⟨h, h.trans (Eigenforms.Towers.hasWeilLayers_iff_hasAutomorphicLayers p X galois)⟩

end MainClauses.AnabelianReciprocity.ProP.Punctured
