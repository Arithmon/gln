import AnabelianGeometry.AbsoluteGrothendieckConjecture.NodalSurfaceGroups.TreeAndCurves
import AnabelianGeometry.AbsoluteGrothendieckConjecture.NodalSurfaceGroups.NodalData.Gluing
import AnabelianGeometry.AbsoluteGrothendieckConjecture.NodalSurfaceGroups.NodalData.ThicknessClass
import AnabelianGeometry.AbsoluteGrothendieckConjecture.NodalSurfaceGroups.NodalData.SemilinearIsomorphisms
import AnabelianGeometry.AbsoluteGrothendieckConjecture.NodalSurfaceGroups.NodalData.InnerAutomorphisms
import AnabelianGeometry.AbsoluteGrothendieckConjecture.NodalSurfaceGroups.NodalData.Fullness
import AnabelianGeometry.AbsoluteGrothendieckConjecture.NodalSurfaceGroups.StabiliserGluing.Main
import AnabelianGeometry.AbsoluteGrothendieckConjecture.NodalSurfaceGroups.GaloisAction.Main
import AnabelianGeometry.AbsoluteGrothendieckConjecture.NodalSurfaceGroups.EquivariantIsomorphisms.Main
import AnabelianGeometry.AbsoluteGrothendieckConjecture.NodalSurfaceGroups.CircleWithSection.Main
import AnabelianGeometry.AbsoluteGrothendieckConjecture.NodalCurves.GluingAndThickness

namespace AbsoluteGrothendieck.NodalSurfaceGroup
open AbsoluteGrothendieck.MarkedGraphOfGroups
variable (p : ℕ) [Fact p.Prime]

theorem circleSectionCyclotomicAction_holds : CircleSectionCyclotomicAction p := CircleWithSection.circleSectionAction_of_tree p (treeWithCharacterAction_holds p)
theorem nodalTheoremCircleSection_holds : NodalTheoremCircleSection p := nodalTheoremCircleSection_of_closed (circleSectionCyclotomicAction_holds p) (nodalTheoremClosed_holds p)
theorem actionOnTowerUnion_holds : ActionOnTowerUnion p := as_glue (induced_isomorphism_inputs_hold p) (extensionIsoFromTowers_holds p) (nodal_stabiliser_theorem p)
theorem semilinearTowerGluing_holds : SemilinearTowerGluing p := semilinearTowerGluing_of_functoriality (induced_isomorphism_inputs_hold p) (extensionIsoFromTowers_holds p) (treeFunctorialityCommonUnit_holds p) (nodal_stabiliser_theorem p)
theorem edgeThicknessClass_holds : EdgeThicknessClass p := as_T (parameterKummerCocycle_holds₂ p) (nodal_stabiliser_theorem p)
theorem nodal_injectivity_theorem : Inj_Cut p := as_inj
theorem nodal_extension_theorem : Ext_Cut p := ext_main p
theorem nodal_extension_theorem_one : StabiliserIsomorphismsGlue p := ext1_main p
theorem nodalIsomorphismsFixedGraph_holds : NodalIsomorphismsFixedGraph p := nodalIsomorphismsFixedGraph_of_gluing (induced_isomorphism_inputs_hold p) (extensionIsoFromTowers_holds p) (curveIsoLiftsToExtensions_holds p) (treeFunctorialityCommonUnit_holds p) (parameterKummerCocycle_holds₂ p)
  (edgeThicknessClass_holds p) (nodal_extension_theorem p) (nodal_injectivity_theorem p) (w89_Lim p) (nodal_stabiliser_theorem p)
theorem actionOnNodalDatum_holds : ActionOnNodalDatum p := act_of (induced_isomorphism_inputs_hold p) (extensionIsoFromTowers_holds p) (nodal_stabiliser_theorem p) (parameterKummerCocycle_holds₂ p) (edgeThicknessClass_holds p)
theorem nodalIsomorphismsClosed_holds : NodalIsomorphismsClosed p := nodalIsomorphismsClosed_of_components (induced_isomorphism_inputs_hold p) (extensionIsoFromTowers_holds p) (curveIsoLiftsToExtensions_holds p) (treeFunctorialityCommonUnit_holds p) (parameterKummerCocycle_holds₂ p)
  (edgeThicknessClass_holds p) (nodal_extension_theorem_one p) (w89_Lim p) (nodal_stabiliser_theorem p)

end AbsoluteGrothendieck.NodalSurfaceGroup
