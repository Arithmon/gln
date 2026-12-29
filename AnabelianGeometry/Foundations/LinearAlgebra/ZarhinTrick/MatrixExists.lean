import Mathlib
import AnabelianGeometry.Foundations.Curves.CurveWithForm.GaloisAction
import AnabelianGeometry.Foundations.LinearAlgebra.ZarhinTrick.QuaternionMatrix
import AnabelianGeometry.Foundations.LinearAlgebra.ZarhinTrick.FourSquares

namespace PadicSections.G.ThetaVarieties

theorem zarhinTrick_Tk_holds : ExistsTransposeMulEqNegOne := by
  intro l _
  obtain ⟨a, b, c, d, h⟩ := PadicSections.G.exists_padic_sum_four_squares_eq_neg_one l
  exact PadicSections.G.exists_transpose_mul_self_eq_neg_one_of_four_squares a b c d h

end PadicSections.G.ThetaVarieties
