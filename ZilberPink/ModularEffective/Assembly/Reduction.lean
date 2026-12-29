import Mathlib
import ZilberPink.Khovanskii.Main
import ZilberPink.ModularCurvesEffective.Pieces.Basic
import ZilberPink.ModularCurvesEffective.Orbits.OrbitBound
import ZilberPink.ModularCurvesEffective.Counting.PointCount
import ZilberPink.ModularCurvesEffective.Khovanskii.Main
import ZilberPink.ModularEffective.Relations.LowCase
import ZilberPink.ModularEffective.Relations.Tree
import ZilberPink.ModularEffective.Germs.Rational
import ZilberPink.ModularEffective.Logarithms.Main
import ZilberPink.ModularEffective.Geometric.GenericPoint
import ZilberPink.ModularEffective.Geometric.BaseChange
import ZilberPink.ModularEffective.Counting.Constants
import ZilberPink.ModularEffective.Counting.Descent
import ZilberPink.ModularEffective.Counting.PilaWilkie
import ZilberPink.ModularEffective.Counting.Main
import ZilberPink.ModularEffective.Counting.IteratedBound
import ZilberPink.ModularEffective.Finiteness
import ZilberPink.ModularEffective.Complexity.DegreeBound
import ZilberPink.ModularEffective.Differential.Lemmas
import ZilberPink.ModularEffective.Differential.RamanujanDerivatives

set_option autoImplicit false
set_option maxSynthPendingDepth 3

namespace ModularEffective.Final

theorem leaves_of (wz : DifferentialDeformationProperty → RationalStatement → ModularLogarithms → EffectiveModularPolynomials → ZilberPinkAuxStatement) : Leaves :=
  ⟨rel_holds, lift_holds, effectiveDefinitionProperty_of_rel_of_lift, jet_holds, emb_holds, differentialDeformationProperty_of, tay_holds, rat_holds, log_holds, phi_holds, wz,
    C.weaklyOptimalDegreeBound_of_primeRelationsBaseChange C.primeRelationsBaseChange_holds, fork_holds, cst_holds, low_holds, cnt_holds, pw_of, fin_holds, acc_holds, k2_holds,
    core_true_of_accumulationSpecialization, k1_holds, o1_holds, tree_holds, largeGaloisOrbitBound_imp_complexityBound, top_of, num_of⟩

theorem geo_and_pilaWilkie_and_optimalBound_of_leaves (l : Leaves) : WeaklyOptimalDegreeBound ∧ PW ∧ OptimalSubvarietyBoundOfAbc :=
  have h := KhovanskiiBound.Final.leaves
  ⟨(pilaWilkie_and_optimalSubvarietyBound_of l).1, (pilaWilkie_and_optimalSubvarietyBound_of l).2 h.alg h.reg (h.hyp h.alg (h.lowDimApproximation₂ h.alg (h.step h.alg h.exit h.lan)) h.det h.reg)
    ModularCurvesEffective.K.Final.J5_holds ModularCurvesEffective.matrixEntryBound_holds (ModularCurvesEffective.largeGaloisOrbitBound_of (ModularCurvesEffective.jInvariant_numerical_estimates_of ZilberPinkModular.Z.ramanujan_differential_equations))⟩

end ModularEffective.Final
