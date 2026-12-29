import Mathlib
import AnabelianGeometry.Foundations.Curves.OrbitReduction.MultiplicitiesFromSingleReduction
import AnabelianGeometry.Foundations.Curves.OrbitReduction.Lemmas

noncomputable section

namespace PadicSections.G.OrbitPushPullProof

open PadicSections.G.PointPairField PadicSections.G.OrbitReductionCount

theorem orbitReductionPushPull_of (hCt : PullbackOrbitCount) : OrbitReductionPushPull :=
  PadicSections.G.OrbitPushPullFromOnePoint.orbitReductionPushPull_of_N1 (PadicSections.G.Lemmas₄.singleReductionPullPush_of_orbitPointReduction PadicSections.G.OrbitPointReductionProof.orbitPointReduction_holds hCt)

end PadicSections.G.OrbitPushPullProof
