import Mathlib
import AnabelianGeometry.Foundations.Curves.ProLTower.Reduction
import AnabelianGeometry.Foundations.Curves.ProLTower.FirstTower
import AnabelianGeometry.Foundations.Curves.ProLTower.SecondTower
import AnabelianGeometry.Foundations.Curves.ProLTower.ConstantsMap
import AnabelianGeometry.Foundations.Curves.ProLTower.Criterion
import AnabelianGeometry.Foundations.Curves.ProLTower.ConstantLift
import AnabelianGeometry.Foundations.Curves.ProLTower.IndexClause
import AnabelianGeometry.Foundations.Curves.ProLTower.LevelField
import AnabelianGeometry.Foundations.Curves.ProLTower.GenusClause
import AnabelianGeometry.Foundations.Curves.ProLTower.KummerClause
import AnabelianGeometry.Foundations.Curves.ProLTower.ParameterClause

noncomputable section

namespace PadicSections.G.Mv

open PadicSections.B

namespace TowerPairGenusExists

theorem genEx : NonHyperellipticDiagonalPair.GenEx := by
  intro k F _ _ _ hk hF
  have := hk
  exact (PadicSections.V.CBaseT_base k F hF).1

end TowerPairGenusExists

theorem nonIsotrivialCurveStatement_of_tower (hT : TowerPairProperty) (hG : PadicSections.G.GaloisTowerGroupIsProL) (hU : PadicSections.G.TowerUnramifiedOutside) (hK2 : PadicSections.G.TowerKummerTheory)
    (hMoU : MoU) (hHw : FunctionFieldRiemannHurwitz) : NonIsotrivialCurveStatement :=
  nonIsotrivialCurveStatement_of_admissible hT TowerConstantAction.constantActionExists_holds
    (SourceTowerAdmissibility.sourceTowerAdmissible_of
      (TowerCriterionProof.towerActionCriterion_of (LevelFunctionFieldProof.towerLevelIsFunctionField_of hG) (LevelIndexProof.levelIndexPrimePower_of hG)
        (LevelParameterProof.levelParametersPreserved_of hG hU) (LevelKummerProof.levelKummerClause_of hG hK2))
      (ConstantLiftProof.constantAutomorphismLift_of hG))
    (TargetTowerAdmissibility.sourceTowerAdmissible'_of
      (TowerCriterionProof.towerActionCriterion_of (LevelFunctionFieldProof.towerLevelIsFunctionField_of hG) (LevelIndexProof.levelIndexPrimePower_of hG)
        (LevelParameterProof.levelParametersPreserved_of hG hU) (LevelKummerProof.levelKummerClause_of hG hK2))
      (ConstantLiftProof.constantAutomorphismLift_of hG))
    (TargetBaseGenusProof.targetBaseGenusNonIsotrivial_of hG hMoU hHw TowerPairGenusExists.genEx)

end PadicSections.G.Mv
