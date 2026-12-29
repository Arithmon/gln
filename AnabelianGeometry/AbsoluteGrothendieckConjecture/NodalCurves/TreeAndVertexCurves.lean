import AnabelianGeometry.AbsoluteGrothendieckConjecture.NodalCurves.InducedIsomorphisms.Hypotheses
import AnabelianGeometry.AbsoluteGrothendieckConjecture.NodalCurves.InducedIsomorphisms.Stabilisers
import AnabelianGeometry.AbsoluteGrothendieckConjecture.NodalCurves.ProPTree.Main
import AnabelianGeometry.AbsoluteGrothendieckConjecture.NodalCurves.ProPTree.CrossedMapNotCoboundary
import AnabelianGeometry.AbsoluteGrothendieckConjecture.NodalCurves.ProPTree.UniversalProperty
import AnabelianGeometry.AbsoluteGrothendieckConjecture.NodalCurves.ProPTree.Rigidity
import AnabelianGeometry.AbsoluteGrothendieckConjecture.NodalCurves.DoubleFunctoriality.GroupFunctoriality
import AnabelianGeometry.AbsoluteGrothendieckConjecture.NodalCurves.DoubleFunctoriality.StabiliserImages
import AnabelianGeometry.AbsoluteGrothendieckConjecture.NodalCurves.GraphBijection.Main
import AnabelianGeometry.AbsoluteGrothendieckConjecture.NodalCurves.NodeGraph.NodeGraph
import AnabelianGeometry.AbsoluteGrothendieckConjecture.NodalCurves.Presentation.Presentation
import AnabelianGeometry.AbsoluteGrothendieckConjecture.NodalCurves.Presentation.Marking
import AnabelianGeometry.AbsoluteGrothendieckConjecture.NodalCurves.Presentation.GenusZeroRigidity
import AnabelianGeometry.AbsoluteGrothendieckConjecture.NodalCurves.VertexCurves.Nodes
import AnabelianGeometry.AbsoluteGrothendieckConjecture.NodalCurves.VertexCurves.Curves

namespace AbsoluteGrothendieck.MarkedGraphOfGroups
variable (p : ℕ) [Fact p.Prime]

theorem proPTree_holds : PT_Cut p := Pt.pt_main p
theorem w89_RN : RN_Cut p := Pt.rn_main p
theorem edgeClassIsoMapsStabilisers_holds : EdgeClassIsoMapsStabilisers p := Fn.mv2_main p
theorem w89_Lim : Lim_Cut p := Pt.lim_main p
theorem graphOfGroupsRigidity_holds : Rig_Cut p := Pt.rig_main p
theorem nodeGraph_holds : Pre_Cut p := pre_main p
theorem graphPresentation_holds : Pres_Cut p := Ps.pres_main
theorem w89_Mark : Mark_Cut p := Ps.mark_main
theorem w89_Zero : Zero_Cut p := Ps.zero_main
theorem w89_Nodes : Nodes_Cut p := nodes_main p
theorem graphOfGroupsFunctoriality_holds : GraphOfGroupsFunctoriality p := Fn.graphOfGroupsFunctoriality_of_graphBijection p (proPTree_holds p) (w89_RN p) (graphOfGroupsRigidity_holds p) (inducedGraphBijection_proof p)
theorem discFunctionProperties_holds₄ : FunAuxiliaryStatement p := as_fun (graphOfGroupsFunctoriality_holds p)
theorem vertexStabiliserProperties_holds : Stab_Cut p := as_stab (graphOfGroupsRigidity_holds p) (discFunctionProperties_holds₄ p)
theorem markedTreeAction_holds : MarkedTreeAction p := as_tree (w89_Nodes p) (nodeGraph_holds p) (proPTree_holds p) (edgeClassIsoMapsStabilisers_holds p) (graphPresentation_holds p) (w89_Lim p)
  (w89_Mark p) (vertexStabiliserProperties_holds p)
theorem graphRigidityAndAction_holds₂ : GraphVertexProperties p := graphRigidityAndAction_of (induced_isomorphism_inputs_hold p) (vertexStabiliserProperties_holds p) (vertexCurves_holds p) (w89_Zero p)
theorem nodeGivesBranchPoint_holds₂ : NodalStatement p := nodeGivesBranchPoint_of (markedTreeAction_holds p) (graphRigidityAndAction_holds₂ p)

end AbsoluteGrothendieck.MarkedGraphOfGroups
