import AnabelianGeometry.ProPGrothendieckConjecture.HomConjecture.Assembly
import AnabelianGeometry.ProPGrothendieckConjecture.HomConjecture.PlaceStabilizers
import AnabelianGeometry.ProPGrothendieckConjecture.HomConjecture.CurveSource
import AnabelianGeometry.ProPGrothendieckConjecture.HomConjecture.ReductionPart01
import AnabelianGeometry.ProPGrothendieckConjecture.HomConjecture.ReductionPart02
import AnabelianGeometry.ProPGrothendieckConjecture.HomConjecture.AlgebraicSubextensionFinite
import AnabelianGeometry.ProPGrothendieckConjecture.CurveGroupHomomorphisms.Assembly.Part02

namespace ProPGrothendieck
theorem homConjecture_of_uniqueTowerMorphism (ht : allUniqueTowerMorphism) : UnramifiedOnModelStatement :=
  hom_conjecture_of_open_and_trivial_cases (fun p _ G _ _ _ _ _ _ => curveProP_openSubgroups_holds p G) (homConjectureOpenCase_of_towers allCurveTowerCofinalLevels_holds (fun p _ k k' _ _ _ _ _ _ G _ _ _ _ _ _ => placeStabilizersUnchanged_holds p k k' G) ht)
    homReductionFirst_main homReductionSecond_main finitelyGeneratedFieldIsCurve_holds vs_holds₂
theorem homConjecture_of_padicConstants (Z : PadicConstantsStatements) : UnramifiedOnModelStatement := homConjecture_of_uniqueTowerMorphism (allUniqueTowerMorphism_holds Z inH)
end ProPGrothendieck
